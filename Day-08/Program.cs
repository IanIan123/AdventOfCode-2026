#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

using System.Text;

string[] input = File.ReadAllLines("data.txt");

var seed = input[0].Split(" ").Last();
var start = int.Parse(input[1].Split(" ").Last());
var length = int.Parse(input[2].Split(" ").Last());

Console.WriteLine($"Seed: {seed}, Password start: {start}, Password length: {length}");

var sb = new StringBuilder(seed);
var step = 0;

while (sb.Length < start + length)
{
    var newPart = sb.ToString().Substring(step, step + 1);
    var newPartReversed = new string([.. newPart.Reverse()]);
    sb.Append(newPartReversed);
    step++;
    Console.WriteLine($"Length: {sb.Length} Password: {sb.ToString()}");
}

var password = sb.ToString().Substring(start - 1, length);

Console.WriteLine($"Part 1: {password}");