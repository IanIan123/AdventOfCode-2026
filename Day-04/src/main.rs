use std::fs;

fn main() {
    let data: String = fs::read_to_string("data.txt").unwrap();
    println!("Part 1: {:?}", run(data.clone()));
    println!("Part 2: {:?}", run(data.replace("\n", "")));
}
    
fn run(data: String) -> i32 {
    let input: Vec<_> = data.lines().collect();
    let mut count = 0;
    for line in &input {
        for size in 1..=line.len() {
            let mut pattern: String = line[..size].to_string();
            let repeat_count = line.len().div_ceil(pattern.len());
            let mut matches = true;
            for c in 0..repeat_count {
                let offset = c * pattern.len();
                let end = (offset + pattern.len()).min(line.len());
                let chunk = &line[offset..end];
                let pattern_snapshot: Vec<char> = pattern.chars().collect();
                let mut pattern_chars = pattern_snapshot.clone();
                for (index, c) in chunk.chars().enumerate() {
                    let pattern_index = (offset + index) % pattern_snapshot.len();
                    let c1 = pattern_snapshot[pattern_index];
                    if c != '?' {
                        if c1 == '?' {
                            pattern_chars[pattern_index] = c;
                        } else if c1 != c {
                            matches = false;
                            break;
                        }
                    }
                    if !matches {
                        break;
                    }
                }
                pattern = pattern_chars.iter().collect();
            }
            if matches {
                let length = pattern.len() as i32;
                count += length;
                break;
            }
        }
    }
    count
}
