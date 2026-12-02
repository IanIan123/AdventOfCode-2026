
use std::collections::HashMap;
use std::fs;

fn main() {
    let pattern: String = "roygbv".to_owned();
    let pattern_dbl = pattern.clone() + &pattern;

    let mut pairs: HashMap<(char, char), usize> = HashMap::new();

    for (i, c) in pattern.chars().enumerate() {
        for d in pattern.chars() {
            let end = pattern_dbl[(i+1)..].find(d);
            let distance = end.unwrap() + 1;
            pairs.insert((c, d), distance);
        }
    }

    let b0: Vec<char> = fs::read_to_string("data.txt").unwrap().chars().collect();
    let b = format!("{}{}", pattern.chars().next().unwrap(), b0.iter().collect::<String>());
    let mut count = 0;

    for (i, c) in b.chars().enumerate().skip(1) {
        let prior = b.chars().nth(i - 1).unwrap();      
        let distance = pairs.get(&(prior, c)).copied();
        count += distance.unwrap_or(0);
    }

    println!("Part 1: {:?}", count);
}
