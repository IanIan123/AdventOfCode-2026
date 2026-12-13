#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

char[][] input = [.. File.ReadAllLines("data.txt").Select(line => line.ToCharArray())];

var numRows = input.Length;
var numCols = input[0].Length;
var obstructionCount = GetObstructionCount();
var totalTileCount = numRows * numCols - obstructionCount;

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

Console.WriteLine($"Rows: {numRows} Cols: {numCols} Obstructions: {obstructionCount} Tiles: {totalTileCount}");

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
var allDamaged = AllDamaged(input, numRows, numCols);
Console.WriteLine($"All Damaged: {allDamaged.Count}");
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
Console.WriteLine($"Part 1: {score}");

allDamaged = AllDamaged(input, numRows, numCols);
Console.WriteLine($"All Damaged: {allDamaged.Count}");

Pass2(0);
var score2 = CalculateScore();

allDamaged = AllDamaged(input, numRows, numCols);
Console.WriteLine($"All Damaged: {allDamaged.Count}");

Console.WriteLine($"Part 2: {score2}");

bool Pass2(int allDamagedIndex)
{
    if (allDamagedIndex == allDamaged.Count)
        return true;

    var point = allDamaged[allDamagedIndex];

    var chunk = GetChunk(point.Y, point.X);
    var compatibles = new List<Connections>();

    foreach (var (character, c) in charConnections.Where(x => !(x.Key is '.' or '#')))
    {
        if (c is VerticalTrace)
        {
            if (
                (chunk.Top is DamagedTrace || chunk.Top.ConnectsDown) &&
                (chunk.Bottom is DamagedTrace || chunk.Bottom.ConnectsUp) &&
                (chunk.Left is DamagedTrace || !chunk.Left.ConnectsRight) &&
                (chunk.Right is DamagedTrace || !chunk.Right.ConnectsLeft))
                    compatibles.Add(c);

        }
        else if (c is HorizontalTrace)
        {
            if (
                (chunk.Left is DamagedTrace || chunk.Left.ConnectsRight) &&
                (chunk.Right is DamagedTrace || chunk.Right.ConnectsLeft) &&
                (chunk.Top is DamagedTrace || !chunk.Top.ConnectsDown) &&
                (chunk.Bottom is DamagedTrace || !chunk.Bottom.ConnectsUp))
                    compatibles.Add(c);
        }
        else if (c is FTrace)
        {
            if (
                (chunk.Left is DamagedTrace || !chunk.Left.ConnectsRight) &&
                (chunk.Right is DamagedTrace || chunk.Right.ConnectsLeft) &&
                (chunk.Bottom is DamagedTrace || chunk.Bottom.ConnectsUp) &&
                (chunk.Top is DamagedTrace || !chunk.Top.ConnectsDown))
                    compatibles.Add(c);
        }
        else if (c is JTrace)
        {
            if (
                (chunk.Left is DamagedTrace || chunk.Left.ConnectsRight) &&
                (chunk.Right is DamagedTrace || !chunk.Right.ConnectsLeft) &&
                (chunk.Bottom is DamagedTrace || !chunk.Bottom.ConnectsUp) &&
                (chunk.Top is DamagedTrace || chunk.Top.ConnectsDown))
                    compatibles.Add(c);
        }
        else if (c is SevenTrace)
        {
            if (
                (chunk.Left is DamagedTrace || chunk.Left.ConnectsRight) &&
                (chunk.Right is DamagedTrace || !chunk.Right.ConnectsLeft) &&
                (chunk.Bottom is DamagedTrace || chunk.Bottom.ConnectsUp) &&
                (chunk.Top is DamagedTrace || !chunk.Top.ConnectsDown))
                    compatibles.Add(c);
        }
        else if (c is LTrace)
        {
            if (
                (chunk.Left is DamagedTrace || !chunk.Left.ConnectsRight) &&
                (chunk.Right is DamagedTrace || chunk.Right.ConnectsLeft) &&
                (chunk.Bottom is DamagedTrace || !chunk.Bottom.ConnectsUp) &&
                (chunk.Top is DamagedTrace || chunk.Top.ConnectsDown))
                    compatibles.Add(c);
        }
    }

    foreach (var compatible in compatibles)
    {
        input[point.Y][point.X] = compatible.Character;

        if (CheckForCycle(point))
        {
            input[point.Y][point.X] = '.';
            continue;
        }

        if (Pass2(allDamagedIndex + 1))
            return true;
    }
    input[point.Y][point.X] = '.';
    return false;
}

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
        ['|'] = 2,
        ['-'] = 3,
        ['F'] = 5,
        ['7'] = 7,
        ['L'] = 11,
        ['J'] = 13,
        ['#'] = 0,
        ['.'] = 0
    };

    var score = 0L;
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
            score += printCosts[input[row][col]] * (1 + row + col * 1000);
    return score;
}

long GetObstructionCount()
{
    var count = 0L;
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
        {
            if (input[row][col] == '#')
                count++;
        }
    return count;
}

bool CheckForCycle(Point startPoint)
{
    var visited = new HashSet<Point>();
    Direction? previouslyWent = null;
    var point = startPoint;

    while (true)
    {
        if (visited.Contains(point))
            return true;

        visited.Add(point);

        if (visited.Count == totalTileCount)
            return false;

        var c = input[point.Y][point.X];

        if (c == '.')
            return false;

        var connections = charConnections[c];

        if (connections.ConnectsUp && previouslyWent != Direction.Down)
        {
            point = new Point(point.Y - 1, point.X);
            previouslyWent = Direction.Up;
        }
        else if (connections.ConnectsDown && previouslyWent != Direction.Up)
        {
            point = new Point(point.Y + 1, point.X);
            previouslyWent = Direction.Down;
        }
        else if (connections.ConnectsRight && previouslyWent != Direction.Left)
        {
            point = new Point(point.Y, point.X + 1);
            previouslyWent = Direction.Right;
        }
        else if (connections.ConnectsLeft && previouslyWent != Direction.Right)
        {
            point = new Point(point.Y, point.X - 1);
            previouslyWent = Direction.Left;
        }
    }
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

static List<Point> AllDamaged(char[][] input, int numRows, int numCols)
{
    var allDamaged = new List<Point>();
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
        {
            var c = input[row][col];
            if (c == '.')
                allDamaged.Add(new Point(row, col));
        }

    return allDamaged;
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

enum Direction
{
    Up,
    Down,
    Left,
    Right
}