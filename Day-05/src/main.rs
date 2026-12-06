use std::collections::HashSet;
use std::fs;
use regex::Regex;

type Operation = Box<dyn Fn(i32) -> i32>;

fn main() -> Result<(), String> {
    let raw = fs::read_to_string("data.txt").map_err(|error| error.to_string())?;
    let data: Vec<Operation> = raw
        .split_whitespace()
        .map(|s| s.trim_matches(|c| c == '[' || c == ']'))
        .map(|s| {
            let operation: Operation = match s {
                "bksp" => Box::new(|source| (source / 10).max(0)),
                "oct" => Box::new(|source| {
                    format!("{source:o}").parse::<i32>().unwrap()
                }),
                // Matches multiplication tokens such as *12.
                _ if Regex::new(r"^\*(\d+)$").unwrap().is_match(s) => {
                    let factor = Regex::new(r"^\*(\d+)$").unwrap().captures(s).unwrap()[1]
                        .parse::<i32>()
                        .map_err(|error| error.to_string())?;
                    Box::new(move |source| source * factor)
                }
                // Matches division tokens such as /12.
                _ if Regex::new(r"^/(\d+)$").unwrap().is_match(s) => {
                    let divisor = Regex::new(r"^/(\d+)$").unwrap().captures(s).unwrap()[1]
                        .parse::<i32>()
                        .map_err(|error| error.to_string())?;
                    if divisor == 0 {
                        return Err(format!("division by zero in token: {s}"));
                    }
                    Box::new(move |source| source / divisor)
                }
                // Matches replacement tokens such as 12->34.
                _ if Regex::new(r"^(\d+)->(\d+)$").unwrap().is_match(s) => {
                    let captures = Regex::new(r"^(\d+)->(\d+)$").unwrap().captures(s).unwrap();
                    let from = captures[1].to_owned();
                    let to = captures[2].to_owned();
                    Box::new(move |source| {
                        source
                            .to_string()
                            .replace(&from, &to)
                            .parse::<i32>()
                            .unwrap()
                    })
                }
                // Matches tokens containing only digits, such as 12.
                _ if Regex::new(r"^\d+$").unwrap().is_match(s) => {
                    let number = s.parse::<i32>().map_err(|error| error.to_string())?;
                    Box::new(move |source| source * 10 + number)
                }
                _ => return Err(format!("unknown token: {s}")),
            };
            Ok(operation)
        })
        .collect::<Result<Vec<_>, String>>()?;

    let mut numbers: Vec<i32> = Vec::new();

    iterate(&mut numbers, &data, 0, 3, 0);

    numbers.sort_unstable();
    numbers.dedup();
    let answer: i32 = numbers.iter().sum();
    println!("Part 1: {answer}");

    let mut seen = HashSet::new();

    iterate2(&data, &mut seen, 0);

    let answer2: i32 = seen.iter().sum();
    println!("Part 2: {answer2}");

    Ok(())
}

fn iterate(numbers: &mut Vec<i32>, operations: &[Operation], depth: i32, max_depth: i32, value: i32) {
    if depth == max_depth {
        numbers.push(value);
        return;
    }
    for op in operations {
        let result = op(value);
        iterate(numbers, operations, depth + 1, max_depth, result);
    }
}

fn iterate2(operations: &[Operation], seen: &mut HashSet<i32>, value: i32) {
    if !seen.insert(value) {
        return;
    }
    for op in operations {
        let mut result = op(value);
        if result >= 10000 {
            result = value;
        }
        iterate2(operations, seen, result);
    }
}