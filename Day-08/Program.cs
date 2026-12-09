#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

using System.Text;

string[] input = File.ReadAllLines("data.txt");

var seed = input[0].Split(" ").Last();
var passwordStartIndex = int.Parse(input[1].Split(" ").Last());
var passwordLength = int.Parse(input[2].Split(" ").Last());

Console.WriteLine($"Seed: {seed}, Password start: {passwordStartIndex}, Password length: {passwordLength}");

char[] buffer = new char[29_000_000];
seed.CopyTo(0, buffer, 0, seed.Length);
var bufferUsed = seed.Length;

var step = 0;
while (bufferUsed < buffer.Length)
{
    var remaining = buffer.Length - bufferUsed;
    var newPartLength = Math.Min(step + 1, remaining);

    if (step + newPartLength > buffer.Length)
        throw new InvalidOperationException($"Source slice exceeds the buffer at step {step}");

    var newPart = buffer.AsSpan(step, newPartLength);
    for (var i = 0; i < newPartLength; i++)
        buffer[bufferUsed + i] = newPart[newPartLength - i - 1];

    bufferUsed += newPartLength;
    step++;
}

Console.WriteLine($"Steps: {step - 1}");

var password1 = new string(buffer, passwordStartIndex - 1, passwordLength);

var stepOffset = 14_142_136;
var stepOffsetSum = stepOffset * (stepOffset + 1) / 2;

var rangeToCopy = new char[stepOffset];
Array.Copy(buffer, stepOffset - 1, rangeToCopy, 0, stepOffset);
Array.Reverse(rangeToCopy);

var passwordStartIndex2 = passwordStartIndex + 100000000000000;
var offSet = passwordStartIndex2 - (stepOffsetSum + seed.Length - stepOffset) - 1;
var password2 = new string(rangeToCopy, (int)offSet, passwordLength);

Console.WriteLine($"Part 1: {password1}");
Console.WriteLine($"Part 2: {password2}");