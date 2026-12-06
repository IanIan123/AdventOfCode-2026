use std::collections::{HashMap, HashSet};
use std::fs;

#[derive(Debug)]
struct Node {
    id: usize,
    x: i32,
    y: i32,
    start_corner: bool,
    start_non_corner: bool,
    connections: HashMap<usize, bool>,
}

fn parse_graph(input: &str) -> HashMap<usize, Node> {
    let mut graph: HashMap<usize, Node> = HashMap::new();

    for line in input.lines().filter(|line| !line.trim().is_empty()) {
        let (node, neighbors) = line.split_once('-').expect("each row must contain '-'");
        let node_id: usize = node.trim().parse().expect("node id must be a number");
        graph.entry(node_id).or_insert_with(|| Node {
            id: node_id,
            x: 0,
            y: 0,
            start_corner: false,
            start_non_corner: false,
            connections: HashMap::new(),
        });

        for neighbor in neighbors.split(',') {
            let neighbor_id: usize = neighbor
                .trim()
                .parse()
                .expect("neighbor id must be a number");
            graph
                .entry(node_id)
                .or_insert_with(|| Node {
                    id: node_id,
                    x: 0,
                    y: 0,
                    start_corner: false,
                    start_non_corner: false,
                    connections: HashMap::new(),
                })
                .connections
                .insert(neighbor_id, true);
            graph
                .entry(neighbor_id)
                .or_insert_with(|| Node {
                    id: neighbor_id,
                    x: 0,
                    y: 0,
                    start_corner: false,
                    start_non_corner: false,
                    connections: HashMap::new(),
                })
                .connections
                .insert(node_id, true);
        }
    }

    graph
}

fn walk_perimeter(
    graph: &mut HashMap<usize, Node>,
    nodes: &[usize],
    corner_ids: &HashSet<usize>,
    start_corner_id: usize,
    start_non_corner_id: usize,
) -> bool {
    let perimeter: HashSet<usize> = nodes.iter().copied().collect();
    let Some(start_corner) = graph.get(&start_corner_id) else {
        return false;
    };
    let (mut x, mut y) = (start_corner.x, start_corner.y);

    for &node_id in nodes {
        if let Some(node) = graph.get_mut(&node_id) {
            node.start_corner = node_id == start_corner_id;
            node.start_non_corner = node_id == start_non_corner_id;
        }
    }

    let mut current_node = start_corner_id;
    let mut previous_node = None;
    let mut direction = (1, 0);
    let mut visited = HashSet::from([start_corner_id]);

    loop {
        let next_node = if previous_node.is_none() {
            Some(start_non_corner_id)
        } else {
            graph.get(&current_node).and_then(|node| {
                let mut candidates: Vec<usize> = node
                    .connections
                    .keys()
                    .copied()
                    .filter(|neighbor| {
                        perimeter.contains(neighbor)
                            && Some(*neighbor) != previous_node
                            && (!visited.contains(neighbor) || *neighbor == start_corner_id)
                    })
                    .collect();
                candidates.sort_unstable();
                candidates.into_iter().next()
            })
        };

        let Some(next_node) = next_node else {
            return false;
        };
        if next_node == start_corner_id {
            return true;
        }
        if !perimeter.contains(&next_node) || visited.contains(&next_node) {
            return false;
        }

        x += direction.0;
        y += direction.1;
        let Some(node) = graph.get_mut(&next_node) else {
            return false;
        };
        node.x = x;
        node.y = y;

        previous_node = Some(current_node);
        current_node = next_node;
        visited.insert(next_node);

        if corner_ids.contains(&current_node) {
            direction = match direction {
                (1, 0) => (0, 1),
                (0, 1) => (-1, 0),
                (-1, 0) => (0, -1),
                (0, -1) => (1, 0),
                _ => unreachable!(),
            };
        }
    }
}

fn assign_side_coordinates(graph: &mut HashMap<usize, Node>, nodes: &[usize]) {
    for node in graph.values_mut() {
        node.x = 0;
        node.y = 0;
        node.start_corner = false;
        node.start_non_corner = false;
    }

    let perimeter: HashSet<usize> = nodes.iter().copied().collect();
    let mut corners: Vec<usize> = nodes
        .iter()
        .copied()
        .filter(|node_id| graph[node_id].connections.len() == 2)
        .collect();
    corners.sort_unstable();

    let Some(&start_corner_id) = corners.first() else {
        return;
    };
    let mut start_neighbors: Vec<usize> = graph[&start_corner_id]
        .connections
        .keys()
        .copied()
        .filter(|neighbor| perimeter.contains(neighbor))
        .collect();
    start_neighbors.sort_unstable();
    let Some(&start_non_corner_id) = start_neighbors.first() else {
        return;
    };

    if let Some(node) = graph.get_mut(&start_corner_id) {
        node.x = 0;
        node.y = 0;
    }
    let corner_ids: HashSet<usize> = corners.into_iter().collect();
    walk_perimeter(
        graph,
        nodes,
        &corner_ids,
        start_corner_id,
        start_non_corner_id,
    );
}

fn find_last_node(
    all_nodes: &mut HashMap<usize, Node>,
    selected_nodes: Vec<usize>,
    seen_nodes: &mut HashSet<usize>,
) -> Option<usize> {
    let selected_set: HashSet<usize> = selected_nodes.iter().copied().collect();
    let start_corner_id = selected_nodes.iter().copied().find(|node_id| {
        all_nodes
            .get(node_id)
            .is_some_and(|node| node.start_corner && node.x == node.y)
    })?;

    let (corner_x, corner_y, start_non_corner_id) = {
        let start_corner = all_nodes.get(&start_corner_id)?;
        let mut corner_neighbors: Vec<usize> = start_corner
            .connections
            .keys()
            .copied()
            .filter(|neighbor| selected_set.contains(neighbor))
            .collect();
        corner_neighbors.sort_unstable();

        if corner_neighbors.len() != 2 {
            return None;
        }

        let start_non_corner_id = corner_neighbors.iter().copied().find(|neighbor| {
            all_nodes
                .get(neighbor)
                .is_some_and(|node| node.start_non_corner)
        })?;

        (
            start_corner.x,
            start_corner.y,
            start_non_corner_id,
        )
    };

    let outer_next_id = all_nodes
        .get(&start_non_corner_id)?
        .connections
        .keys()
        .copied()
        .find(|neighbor| selected_set.contains(neighbor) && *neighbor != start_corner_id)?;

    let mut remaining: Vec<usize> = all_nodes
        .values()
        .filter(|node| !seen_nodes.contains(&node.id))
        .map(|node| node.id)
        .collect();
    remaining.sort_unstable();

    if remaining.len() == 1 {
        let final_node_id = remaining[0];
        let final_node = all_nodes.get_mut(&final_node_id)?;
        final_node.x = corner_x + 1;
        final_node.y = corner_y + 1;
        final_node.start_corner = true;
        seen_nodes.insert(final_node_id);
        return Some(final_node_id);
    }

    let mut next_selected: Vec<usize> = all_nodes
        .values()
        .filter(|node| {
            !seen_nodes.contains(&node.id)
                && node
                    .connections
                    .keys()
                    .any(|neighbor| selected_set.contains(neighbor))
        })
        .map(|node| node.id)
        .collect();
    next_selected.sort_unstable();

    let min_x = selected_nodes
        .iter()
        .filter_map(|node_id| all_nodes.get(node_id).map(|node| node.x))
        .min()?;
    let max_x = selected_nodes
        .iter()
        .filter_map(|node_id| all_nodes.get(node_id).map(|node| node.x))
        .max()?;
    let min_y = selected_nodes
        .iter()
        .filter_map(|node_id| all_nodes.get(node_id).map(|node| node.y))
        .min()?;
    let max_y = selected_nodes
        .iter()
        .filter_map(|node_id| all_nodes.get(node_id).map(|node| node.y))
        .max()?;

    let current_corners: Vec<usize> = selected_nodes
        .iter()
        .copied()
        .filter(|node_id| {
            all_nodes.get(node_id).is_some_and(|node| {
                (node.x == min_x || node.x == max_x)
                    && (node.y == min_y || node.y == max_y)
            })
        })
        .collect();
    let mut next_corner_positions = Vec::new();
    for current_corner_id in current_corners {
        let current_corner = all_nodes.get(&current_corner_id)?;
        let current_neighbors: Vec<usize> = current_corner
            .connections
            .keys()
            .copied()
            .filter(|neighbor| selected_set.contains(neighbor))
            .collect();
        if current_neighbors.len() != 2 {
            continue;
        }

        let next_corner = all_nodes
            .values()
            .filter(|node| {
                !seen_nodes.contains(&node.id)
                    && current_neighbors
                        .iter()
                        .all(|neighbor| node.connections.contains_key(neighbor))
            })
            .map(|node| node.id)
            .min()?;
        let next_x = if current_corner.x == min_x {
            current_corner.x + 1
        } else {
            current_corner.x - 1
        };
        let next_y = if current_corner.y == min_y {
            current_corner.y + 1
        } else {
            current_corner.y - 1
        };
        next_corner_positions.push((current_corner_id, next_corner, next_x, next_y));
    }

    let (next_start_corner_id, next_start_x, next_start_y) = next_corner_positions
        .iter()
        .find(|(outer_corner_id, _, _, _)| *outer_corner_id == start_corner_id)
        .map(|(_, inner_corner_id, x, y)| (*inner_corner_id, *x, *y))?;

    let next_start_non_corner_id = next_selected.iter().copied().find(|node_id| {
        all_nodes.get(node_id).is_some_and(|node| {
            node.connections.contains_key(&next_start_corner_id)
                && node.connections.contains_key(&outer_next_id)
        })
    })?;

    for &node_id in &next_selected {
        if let Some(node) = all_nodes.get_mut(&node_id) {
            node.start_corner = false;
            node.start_non_corner = false;
        }
    }
    if let Some(node) = all_nodes.get_mut(&next_start_corner_id) {
        node.x = next_start_x;
        node.y = next_start_y;
    }

    let next_corner_ids: HashSet<usize> = next_corner_positions
        .iter()
        .map(|(_, corner_id, _, _)| *corner_id)
        .collect();
    if !walk_perimeter(
        all_nodes,
        &next_selected,
        &next_corner_ids,
        next_start_corner_id,
        next_start_non_corner_id,
    ) {
        return None;
    }

    seen_nodes.extend(next_selected.iter().copied());
    find_last_node(all_nodes, next_selected, seen_nodes)
}

fn write_node_plot(graph: &HashMap<usize, Node>, path: &str) -> std::io::Result<()> {
    let min_x = graph.values().map(|node| node.x).min().unwrap_or(0);
    let max_x = graph.values().map(|node| node.x).max().unwrap_or(0);
    let min_y = graph.values().map(|node| node.y).min().unwrap_or(0);
    let max_y = graph.values().map(|node| node.y).max().unwrap_or(0);
    let id_width = graph
        .keys()
        .map(|node_id| node_id.to_string().len())
        .max()
        .unwrap_or(1);
    let label_width = max_x
        .to_string()
        .len()
        .max(max_y.to_string().len())
        .max(1);
    let cell_width = id_width.max(label_width) + 1;

    let mut positions: HashMap<(i32, i32), Vec<usize>> = HashMap::new();
    for node in graph.values() {
        positions
            .entry((node.x, node.y))
            .or_default()
            .push(node.id);
    }
    for node_ids in positions.values_mut() {
        node_ids.sort_unstable();
    }

    let mut plot = format!("{:>label_width$} |", "y");
    for x in min_x..=max_x {
        plot.push_str(&format!(" {:>cell_width$}", x));
    }
    plot.push('\n');

    for y in (min_y..=max_y).rev() {
        plot.push_str(&format!("{:>label_width$} |", y));
        for x in min_x..=max_x {
            let cell = positions
                .get(&(x, y))
                .map(|node_ids| {
                    node_ids
                        .iter()
                        .map(usize::to_string)
                        .collect::<Vec<_>>()
                        .join(",")
                })
                .unwrap_or_else(|| ".".to_string());
            plot.push_str(&format!(" {:>cell_width$}", cell));
        }
        plot.push('\n');
    }

    fs::write(path, plot)
}

fn main() -> std::io::Result<()> {
    let input = fs::read_to_string("data.txt")?;
    let mut graph = parse_graph(&input);
    let mut nodes: Vec<usize> = graph
        .values()
        .filter(|node| node.connections.len() < 4)
        .map(|node| node.id)
        .collect();
    nodes.sort_unstable();

    assign_side_coordinates(&mut graph, &nodes);

    let mut seen: HashSet<usize> = HashSet::new();
    for &node_id in &nodes {
        seen.insert(node_id);
    }

    let last_node = find_last_node(&mut graph, nodes, &mut seen);
    write_node_plot(&graph, "node_plot.txt")?;
    let mut all_node_ids: Vec<usize> = graph.keys().copied().collect();
    all_node_ids.sort_unstable();
    for node_id in all_node_ids {
        let node = &graph[&node_id];
        println!(
            "Node {}: ({}, {}), start_corner: {}, start_non_corner: {}",
            node.id, node.x, node.y, node.start_corner, node.start_non_corner
        );
    }
    for node_id in [1, 2, 3] {
        match graph.get(&node_id) {
            Some(node) => println!("Requested node {node_id} coordinates: ({}, {})", node.x, node.y),
            None => println!("Requested node {node_id} was not found"),
        }
    }
    println!("{last_node:?}");
    Ok(())
}
