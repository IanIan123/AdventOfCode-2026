#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

string[] input = File.ReadAllLines("data.txt");

var mazes = GetMaps(input);

for (var i = 0; i < mazes.Count; i++)
{
    PrintMaze(i, mazes[i]);
}

static IList<Maze> GetMaps(string[] input)
{
    IList<Maze> mazes = [];
    IList<List<char>> currentMaze = [];
    IList<Point> robots = [];
    IList<Point> shelters = [];

    for (var row = 0; row < input.Length; row++)
    {
        if (input[row] == string.Empty)
        {
            mazes.Add(new Maze([.. currentMaze.Select(x => x.ToArray())], robots, shelters));
            currentMaze = [];
            robots = [];
            shelters = [];
            continue;
        }

        currentMaze.Add([..input[row]]);

        for (var col = 0; col < input[row].Length; col++)
        {
            var c = input[row][col];
            if (c == '@')
                robots.Add(new(row, col));
            else if (c == 'S')
                shelters.Add(new(row, col));
        }
    }
    mazes.Add(new Maze([.. currentMaze.Select(x => x.ToArray())], robots, shelters));
    return mazes;
}

static void PrintMaze(int id, Maze maze)
{
    Console.WriteLine();
    Console.WriteLine($"Maze: {id} Robots: {maze.Robots.Count} Shelters: {maze.Shelters.Count}");
    Console.WriteLine();
    foreach (var chars in maze.Map)
    {
        foreach (var c in chars)
            Console.Write($"{c}");
        Console.WriteLine();
    }
}

record Maze(char[][] Map, IList<Point> Robots, IList<Point> Shelters);

record Point(int Y, int X);
