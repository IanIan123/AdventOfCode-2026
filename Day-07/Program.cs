#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

using System.Collections;
using System.Runtime.CompilerServices;

string[] input0 = File.ReadAllLines("data.txt");

var items = input0.Select<string, Instruction>(static instr => {
    var split = instr.Split(" ");
    return split switch
    {
        [var id, _, "at", var pos] when pos.Split(',') is [var x, var y] =>
            new At(id, new Position(int.Parse(x), int.Parse(y))),
        [var id, _, "between", var a, _, var b] => new Between(id, a, b),
        [var id, _, var from, "from", var fromId] when from.Split(',') is [var x, var y] =>
            new From(id, new Position(int.Parse(x), int.Parse(y)), fromId),
        _ => throw new FormatException($"Unrecognized instruction: {instr}")
    };
})
.ToList();

var pos = Find("SHOVEL");

Console.WriteLine($"Part 1: {pos.X},{pos.Y}");

Position Find(string id)
{
    var instr = items.Single(x => x.Id == id);
    switch (instr)
    {
        case Between b:
        {
            var left = Find(b.LeftId);
            var right = Find(b.RightId);
            var x = right.X + ((left.X - right.X) / 2);
            var y = right.Y + ((left.Y - right.Y) / 2);
            return new Position(x, y);
        }
        case At a:
            return a.Position;
        case From f:
        {
            var from = Find(f.FromId);
            var fPos = f.Position;
            var x = from.X + fPos.X;
            var y = from.Y + fPos.Y;
            return new Position(x, y);
        }
        default:
            throw new InvalidOperationException($"Unhandled instruction: {instr}");
    }
}

record Position(int X, int Y);

record Between (string Id, string LeftId, string RightId)
{
    public override string ToString() => $"{Id} {LeftId} between {RightId}";
}
record At(string Id, Position Position)
{
    public override string ToString() => $"{Id} x={Position.X} y={Position.Y}";
}
record From(string Id, Position Position, string FromId)
{
    public override string ToString() => $"{Id} x={Position.X} y={Position.Y} from {FromId}";
}

readonly union Instruction(At, From, Between)
{
    public string Id => this switch
    {
        At a      => a.Id,
        From f    => f.Id,
        Between b => b.Id,
    };
    public override string ToString() => Value?.ToString() ?? "";
}
