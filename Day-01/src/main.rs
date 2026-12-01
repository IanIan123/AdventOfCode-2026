use std::{collections::HashMap, fs};

fn main() {
    let contents = fs::read_to_string("data.txt")
        .expect("Should have been able to read the file");
    let parts: std::str::Lines<'_> = contents.lines();
    let collection: Vec<&str> = parts.collect();
    let b: Vec<i32> = collection.iter()
        .map(|x| x.parse::<i32>().unwrap()).collect();

    let mut max = b.into_iter()
        .fold(HashMap::<i32, usize>::new(), |mut m, x| {
            *m.entry(x).or_default() += 1;
            m
        })
        .into_iter()
        .collect::<Vec<_>>();

    max.sort_by(|a, b| b.1.cmp(&a.1));
     
    let max2 = max.clone().into_iter().take(3)
    .fold(1, |mut acc, x| {
        println!("{}: {}", x.0, x.1);
        acc *= x.0;
        acc
    });

    println!("Part 1: {max2:?}");

    max.sort_by(|a, b| a.1.cmp(&b.1));
        
    let max3 = max.into_iter().take(3)
    .fold(1, |mut acc, x| {
        println!("{}: {}", x.0, x.1);
        acc *= x.0;
        acc
    });

    println!("Part 2: {max3:?}");
}