#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

string[] input = File.ReadAllLines("data.txt");

var numRows = input.Length;
var numCols = input[0].Length;

Console.WriteLine($"Rows: {numRows} Cols: {numCols}");

/*
# is an obstruction; no traces can pass through this tile.
. is a damaged trace. A trace clearly was supposed to be here, but you can't tell what shape it needs to be.
| is a vertical trace. It connects to the tiles above and below it.
- is a horizontal trace. It connects to its left and right.
F connects to the tile below it and the tile to the right.
7 connects to the tile below it and the tile to the left.
L connects to the tile above it and the tile to the right.
J connects to the tile above it and the tile to the left.
*/

var score = CalculateScore(input, numRows, numCols);

Console.WriteLine($"Part 1: {score}");

static int CalculateScore(string[] input, int numRows, int numCols)
{
    Dictionary<char, int> printCosts = new()
    {
        ['|'] = 2,
        ['-'] = 3,
        ['F'] = 5,
        ['7'] = 7,
        ['L'] = 11,
        ['J'] = 13,
        ['#'] = 0,
        ['.'] = 0,
    };

    var score = 0;
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
            score += printCosts[input[row][col]] * (1 + row + col * 1000);
    return score;
}