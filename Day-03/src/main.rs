
use std::fs;

fn main() {
    let input: Vec<Vec<char>> = fs::read_to_string("data.txt")
        .unwrap()
        .lines()
        .map(|line| line.chars().collect())
        .collect();

    let mut points: Vec<(usize, usize)> = Vec::new();
    
    for (row, row_data) in input.iter().enumerate() {
        let columns: Vec<usize> = row_data
            .iter()
            .enumerate()
            .filter_map(|(col, &cell)| (cell == '#').then_some(col))
            .collect();

        for &column in &columns {
            points.push((column, row));
        }
    }

    let mut count = 0;

   for i in 0..points.len() {
        for j in 0..points.len() {
            if i == j {
                continue;
            }
            let (x1, y1) = points[i];
            let (x2, y2) = points[j];
            let (x1, y1) = (x1 as isize, y1 as isize);
            let (x2, y2) = (x2 as isize, y2 as isize);
            let diff_x = x2 - x1;
            let diff_y = y2 - y1;

            let point0 = (x1 + diff_y, y1 - diff_x);
            let point1 = (x2 + diff_y, y2 - diff_x);
            let point2 = (x1 - diff_y, y1 + diff_x);
            let point3 = (x2 - diff_y, y2 + diff_x);

            let is_hash = |x: isize, y: isize| {
                usize::try_from(y)
                    .ok()
                    .and_then(|row| input.get(row))
                    .and_then(|row| {
                        usize::try_from(x)
                            .ok()
                            .and_then(|col| row.get(col))
                    })
                    == Some(&'#')
            };

            let point0_is_hash = is_hash(point0.0, point0.1);
            let point1_is_hash = is_hash(point1.0, point1.1);
            if point0_is_hash && point1_is_hash {
                count += 1;
            }

            let point2_is_hash = is_hash(point2.0, point2.1);
            let point3_is_hash = is_hash(point3.0, point3.1);
            if point2_is_hash && point3_is_hash {
                count += 1;
            }
        }
     }

    println!("Count: {:?}", count / 8);
}
