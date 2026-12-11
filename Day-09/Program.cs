#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

char[][] input = [.. File.ReadAllLines("data.txt").Select(line => line.ToCharArray())];

var numRows = input.Length;
var numCols = input[0].Length;

Dictionary<string, char> chunkPatterns = new()
{
    ["""
    ?(#L)?
    #.?
    ???
    """] = 'F',

    ["""
    ?##
    ?.#
    ???
    """] = '7',

    ["""
    ???
    ?.(#F)
    ?(#7)?
    """] = 'J',

    ["""
    ???
    #.?
    ?(#F)?
    
    """] = 'L',

    ["""
    ???
    (-FL).(-7J)
    ???
    
    """] = '-',

    ["""
    ?(|F7)?
    ?.?
    ?(|LJ)?
    
    """] = '|',

    ["""
    ???
    |.|
    ???
    
    """] = '|',
    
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
PrintInput(input);

Console.WriteLine($"Part 1: {score}");

int Pass()
{
    var changes = 0;
    for (var row = 0; row < numRows; row++)
        for (var col = 0; col < numCols; col++)
        {
            if (input[row][col] != '.')
                continue;

            var c = GetChunk(row, col);
                //Console.WriteLine($"row: {row} col {col}");
                //PrintChunk(c);
            foreach (var (pattern, replacement) in chunkPatterns)
            {
                if (!MatchesChunk(c, pattern))
                    continue;


                input[row][col] = replacement;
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
        TopLeft: points[0][0],
        TopMiddle: points[0][1],
        TopRight: points[0][2],
        MiddleLeft: points[1][0],
        MiddleMiddle: points[1][1],
        MiddleRight: points[1][2],
        BottomLeft: points[2][0],
        BottomMiddle: points[2][1],
        BottomRight: points[2][2]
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
    Console.WriteLine($"{chunk.TopLeft}{chunk.TopMiddle}{chunk.TopRight}");
    Console.WriteLine($"{chunk.MiddleLeft}{chunk.MiddleMiddle}{chunk.MiddleRight}");
    Console.WriteLine($"{chunk.BottomLeft}{chunk.BottomMiddle}{chunk.BottomRight}");
    Console.WriteLine("");
}

bool MatchesChunk(Chunk chunk, string pattern)
{
    var rows = pattern.Trim().Replace("\r", "").Split('\n');
    if (rows.Length != 3)
        throw new ArgumentException("Chunk patterns must contain exactly 3 rows.");

    char[][] actual =
    [
        [chunk.TopLeft, chunk.TopMiddle, chunk.TopRight],
        [chunk.MiddleLeft, chunk.MiddleMiddle, chunk.MiddleRight],
        [chunk.BottomLeft, chunk.BottomMiddle, chunk.BottomRight]
    ];

    for (var row = 0; row < 3; row++)
    {
        var patternIndex = 0;

        for (var col = 0; col < 3; col++)
        {
            if (patternIndex >= rows[row].Length)
                throw new ArgumentException("Each chunk pattern row must contain exactly 3 pattern positions.");

            if (rows[row][patternIndex] == '(')
            {
                var closingIndex = rows[row].IndexOf(')', patternIndex + 1);
                if (closingIndex < 0)
                    throw new ArgumentException("Chunk pattern character groups must end with ')'.");

                var choices = rows[row].Substring(patternIndex + 1, closingIndex - patternIndex - 1);
                if (!choices.Contains(actual[row][col]))
                    return false;

                patternIndex = closingIndex + 1;
            }
            else
            {
                var patternChar = rows[row][patternIndex];
                if (patternChar != '?' && patternChar != actual[row][col])
                    return false;

                patternIndex++;
            }
        }

        if (patternIndex != rows[row].Length)
            throw new ArgumentException("Each chunk pattern row must contain exactly 3 pattern positions.");
    }

    return true;
}

void PrintInput(char[][] grid)
{
    Console.WriteLine("");
    foreach (var row in grid)
        Console.WriteLine(new string(row));
    Console.WriteLine("");
}

record Point(int Y, int X);
record Chunk(char TopLeft, char TopMiddle, char TopRight, char MiddleLeft, char MiddleMiddle, char MiddleRight, char BottomLeft, char BottomMiddle, char BottomRight);