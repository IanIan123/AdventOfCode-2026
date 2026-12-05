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
        for pattern_length in 1..=line.len() {
            let mut pattern_chars: Vec<char> = line[..pattern_length].chars().collect();
            let repeat_count = line.len().div_ceil(pattern_length);
            let mut matches = true;
            for chunk_index in 0..repeat_count {
                let offset = chunk_index * pattern_length;
                let end = (offset + pattern_length).min(line.len());
                for (index, c) in line[offset..end].chars().enumerate() {
                    if c == '?' {
                        continue;
                    }
                    match pattern_chars[index] {
                        '?' => pattern_chars[index] = c,
                        c1 if c1 != c => {
                            matches = false;
                            break;
                        }
                        _ => {}
                    }
                }
                if !matches {
                    break;
                }
            }
            if matches {
                count += pattern_length as i32;
                break;
            }
        }
    }
    count
}
