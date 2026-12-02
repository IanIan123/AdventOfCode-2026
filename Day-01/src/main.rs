use std::{fs};
use counter::Counter;

fn main() {
    let b: Vec<i32> = fs::read_to_string("data.txt")
        .unwrap()
        .lines()
        .map(|x| x.parse::<i32>()
        .unwrap()).collect();

    let max1 = top_product(b.iter().copied());
    let max2 = top_product(b.iter().rev().copied());

    println!("Part 1: {max1:?}");
    println!("Part 2: {max2:?}");
}

fn top_product(items: impl Iterator<Item = i32>) -> i32 {
    items
        .collect::<Counter<_>>()
        .k_most_common_ordered(3)
        .iter()
        .map(|(v, _)| v)
        .product()
}