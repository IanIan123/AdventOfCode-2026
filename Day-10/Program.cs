#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

using System.Collections;
using Microsoft.VisualBasic;

string[] input = File.ReadAllLines("data.txt");

var mazes = GetMaps(input);
var totalPathsPerMaze = new List<long>();

for (var i = 0; i < mazes.Count; i++)
{
    Console.WriteLine($"Maze: {i+1}");
    var maze = mazes[i];
    long totalPaths = 0;
    foreach (var robot in maze.Robots)
    {
        var stepsToClosestShelter = long.MaxValue;
        foreach (var shelter in maze.Shelters)
        {
            var pathLength = GetMinPath(maze.Map, robot, shelter);
            stepsToClosestShelter = Math.Min(stepsToClosestShelter, pathLength);
        }
        totalPaths += stepsToClosestShelter;
    }
    Console.WriteLine($"Min path length total: {totalPaths}");
    totalPathsPerMaze.Add(totalPaths);
    //PrintMaze(i, mazes[i]);
}

var answer = totalPathsPerMaze.Aggregate(1L, (x, y) => x * y);
Console.WriteLine($"Part 1: {answer}");

long GetMinPath(char[][] map, Point robotStart, Point shelter)
{
    var queue = new Queue<Instruction>();
    var visited = new HashSet<Point>();
    queue.Enqueue(new Instruction('-', robotStart, null));
    visited.Add(robotStart);
    Instruction? lastInstruction = null;

    while (queue.Count > 0)
    {
        var item = queue.Dequeue();
        if (item.Point.Y == shelter.Y && item.Point.X == shelter.X)
        {
            lastInstruction = item;
            break;
        }

        visited.Add(item.Point);

        var newPoints = GetPoints(item, map, visited);
        foreach (var newPoint in newPoints)
            queue.Enqueue(newPoint);
    }

    var instructionList = new List<char>();
    var tempInstruction = lastInstruction;
    while (tempInstruction != null)
    {
        instructionList.Add(tempInstruction.Op);
        tempInstruction = tempInstruction.Previous;
    }
    var instructions = new string([.. instructionList]).TrimEnd('-');

    return instructions.Length == 0 ? long.MaxValue : instructions.Length;
}

IList<Instruction> GetPoints(Instruction instruction, char[][] map, HashSet<Point> visited)
{
    var newPoints = new (Point point, char instr)[]
    {
        (new(-1, 0), 'U'), (new(0, -1), 'L'), (new(1, 0), 'D'), (new(0, 1), 'R')
    }
    .Select(x =>
        (point: new Point(instruction.Point.Y + x.point.Y, instruction.Point.X + x.point.X),
            instr: x.instr)
    )
    .Where(x =>
    {
        var p = x.point;

        if (p.Y < 0 || p.X < 0 || p.Y >= map.Length || p.Y >= map[0].Length)
            return false;

        if (visited.Contains(x.point))
            return false;

        var c = map[x.point.Y][x.point.X];
        return c != '#';
    })
    .Select(x => new Instruction(x.instr, x.point, instruction));

    return [.. newPoints];
}

static IList<Maze> GetMaps(string[] input)
{
    IList<Maze> mazes = [];
    IList<List<char>> currentMaze = [];
    IList<Point> robots = [];
    IList<Point> shelters = [];
    var yOffset = 0;

    for (var row = 0; row < input.Length; row++)
    {
        if (input[row] == string.Empty)
        {
            mazes.Add(new Maze([.. currentMaze.Select(x => x.ToArray())], robots, shelters));
            currentMaze = [];
            robots = [];
            shelters = [];
            yOffset = row + 1;
            continue;
        }

        currentMaze.Add([..input[row]]);

        for (var col = 0; col < input[row].Length; col++)
        {
            var c = input[row][col];
            if (c == '@')
                robots.Add(new(row - yOffset, col));
            else if (c == 'S')
                shelters.Add(new(row - yOffset, col));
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

record Instruction(char Op, Point Point, Instruction? Previous); 