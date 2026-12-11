#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

char[][] input = [.. File.ReadAllLines("data.txt").Select(line => line.ToCharArray())];

var numRows = input.Length;
var numCols = input[0].Length;

Dictionary<char, Connections> charConnections = new()
{
    ['#'] = new Obstruction(),
    ['.'] = new DamagedTrace(),
    ['|'] = new VerticalTrace(),
    ['-'] = new HorizontalTrace(),
    ['F'] = new FTrace(),
    ['7'] = new SevenTrace(),
    ['L'] = new LTrace(),
    ['J'] = new JTrace()
};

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

var totalChanges = 0;
while (true)
{
    var changes = Pass();
    if (changes == 0)
        break;

    totalChanges += changes;
}

Console.WriteLine($"Changes: {totalChanges}");

var score = CalculateScore();
//PrintInput(input);

Console.WriteLine($"Part 1: {score}");

int Pass()
{
    var changes = 0;
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
        {
            if (input[row][col] != '.')
                continue;

            var chunk = GetChunk(row, col);

            foreach (var (character, c) in charConnections)
            {
                if (character is '.' or '#')
                    continue;

                bool compatible = false;

                if (c is VerticalTrace)
                {
                    compatible =
                        (chunk.Top.ConnectsDown &&
                        chunk.Bottom.ConnectsUp)
                        ||
                        chunk.Left is not DamagedTrace && !chunk.Left.ConnectsRight &&
                        chunk.Right is not DamagedTrace && !chunk.Right.ConnectsLeft;
                        
                }
                else if (c is HorizontalTrace)
                {
                    compatible =
                        (chunk.Left.ConnectsRight &&
                        chunk.Right.ConnectsLeft)
                        ||
                        chunk.Top is not DamagedTrace && !chunk.Top.ConnectsDown &&
                        chunk.Bottom is not DamagedTrace && !chunk.Bottom.ConnectsUp;
                        
                }
                else if (c is FTrace)
                {
                    compatible =
                        (chunk.Right.ConnectsLeft &&
                        chunk.Bottom.ConnectsUp)
                        ||
                        chunk.Top is not DamagedTrace && !chunk.Top.ConnectsDown &&
                        chunk.Left is not DamagedTrace && !chunk.Left.ConnectsRight;
                }
                else if (c is JTrace)
                {
                    compatible =
                        (chunk.Left.ConnectsRight &&
                        chunk.Top.ConnectsDown)
                        ||
                        chunk.Bottom is not DamagedTrace && !chunk.Bottom.ConnectsUp &&
                        chunk.Right is not DamagedTrace && !chunk.Right.ConnectsLeft;
                }
                else if (c is SevenTrace)
                {
                    compatible =
                        (chunk.Left.ConnectsRight &&
                        chunk.Bottom.ConnectsUp)
                        ||
                        chunk.Top is not DamagedTrace && !chunk.Top.ConnectsDown &&
                        chunk.Right is not DamagedTrace && !chunk.Right.ConnectsLeft;
                }
                else if (c is LTrace)
                {
                    compatible =
                        (chunk.Right.ConnectsLeft &&
                        chunk.Top.ConnectsDown)
                        ||
                        chunk.Bottom is not DamagedTrace && !chunk.Bottom.ConnectsUp &&
                        chunk.Left is not DamagedTrace && !chunk.Left.ConnectsRight;
                }

                if (!compatible)
                    continue;

                input[row][col] = character;
                changes++;
                break;
            }
        }
    return changes;
}

Chunk GetChunk(int row, int col)
{
    var points = new Point[][]
    {
        [new(-1, -1), new(-1, 0),new(-1, 1)],
        [new(0, -1), new(0, 0), new(0, 1)],
        [new(1, -1), new(1, 0), new(1, 1)]
    }
    .Select(p0 => p0.Select(p => new Point(p.Y + row, p.X + col)))
    .Select(p0 => p0.Select(p => p.Y >= 0 && p.Y < numRows && p.X >= 0 && p.X < numCols ?
        input[p.Y][p.X] : '#').ToArray())
    .ToArray();

    var chunk = new Chunk
    (
        Top: charConnections[points[0][1]],
        Left: charConnections[points[1][0]],
        Centre: charConnections[points[1][1]],
        Right: charConnections[points[1][2]],
        Bottom: charConnections[points[2][1]]
    );

    return chunk;
}

long CalculateScore()
{
    Dictionary<char, int> printCosts = new()
    {
        ['|'] = 2, ['-'] = 3, ['F'] = 5, ['7'] = 7, ['L'] = 11, ['J'] = 13, ['#'] = 0, ['.'] = 0
    };

    var score = 0L;
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
            score += printCosts[input[row][col]] * (1 + row + col * 1000);
    return score;
}

void PrintChunk(Chunk chunk)
{
    Console.WriteLine("");
    Console.WriteLine($" {chunk.Top.Character} ");
    Console.WriteLine($"{chunk.Left.Character}{chunk.Centre.Character}{chunk.Right.Character}");
    Console.WriteLine($" {chunk.Bottom.Character} ");
    Console.WriteLine("");
}

void PrintInput(char[][] grid)
{
    Console.WriteLine("");
    foreach (var row in grid)
        Console.WriteLine(new string(row));
    Console.WriteLine("");
}

record Point(int Y, int X);
record Chunk(Connections Top, Connections Left, Connections Centre, Connections Right, Connections Bottom);

abstract record Connections(char Character, bool ConnectsLeft, bool ConnectsRight, bool ConnectsUp, bool ConnectsDown);

record Obstruction() : Connections('#', false, false, false, false);
record DamagedTrace() : Connections('.', false, false, false, false);
record VerticalTrace() : Connections('|', false, false, true, true);
record HorizontalTrace() : Connections('-', true, true, false, false);
record FTrace() : Connections('F', false, true, false, true);
record SevenTrace() : Connections('7', true, false, false, true);
record LTrace() : Connections('L', false, true, true, false);
record JTrace() : Connections('J', true, false, true, false);