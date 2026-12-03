
use std::collections::HashMap;
use std::fs;

fn main() {
    let pattern = "roygbv";
    let program0 = fs::read_to_string("data.txt").unwrap();

    let distances = calculate_pair_distances(pattern);
    let mut program = make_program(&program0, pattern);

    let count1 = calculate_distance(&distances, &program);

    sort_program(pattern, &mut program);
    let count2 = calculate_distance(&distances, &program);

    println!("Part 1: {:?}", count1);
    println!("Part 2: {:?}", count2);
}

fn calculate_pair_distances(pattern: &str) -> HashMap<(char, char), usize> {
    let pattern_dbl = pattern.to_owned() + pattern;
    let mut pairs: HashMap<(char, char), usize> = HashMap::new();
    for (i, c) in pattern.chars().enumerate() {
        for d in pattern.chars() {
            let end = pattern_dbl[(i + 1)..].find(d);
            let distance = end.unwrap() + 1;
            pairs.insert((c, d), distance);
        }
    }
    pairs
}

fn make_program(input: &str, pattern: &str) -> Vec<char> {
    let mut program = Vec::with_capacity(input.len() + 1);
    program.push(pattern.chars().next().unwrap());
    program.extend(input.chars());
    program
}

fn calculate_distance(pairs: &HashMap<(char, char), usize>, program: &[char]) -> usize {
    let mut count = 0;
    for (i, c) in program.iter().enumerate().skip(1) {
        let prior = program[i - 1];
        let distance = pairs[&(prior, *c)];
        count += distance;
    }
    count
}

fn sort_program(pattern: &str, program: &mut [char]) {
    let rotated_pattern = pattern[1..].to_owned() + &pattern[0..1];
    let sort_pattern: String = rotated_pattern.chars().rev().collect();
    program.sort_by_key(|character| sort_pattern.find(*character).unwrap());
}
