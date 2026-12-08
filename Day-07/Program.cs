#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

using System.Collections;
using System.Runtime.CompilerServices;

string[] input0 = File.ReadAllLines("data.txt");

var items = input0.SelectMany<string, Instruction>(static instr => {
    var split = instr.Split(" ");
    return [split switch
    {
        [var id, _, "at", var pos] when pos.Split(',') is [var x, var y] =>
            new At(id, new Position(int.Parse(x), int.Parse(y))),
        [var id, _, "between", var a, _, var b] => new Between(id, a, b),
        [var id, _, var from, "from", var fromId] when from.Split(',') is [var x, var y] =>
            new From(id, new Position(int.Parse(x), int.Parse(y)), fromId),
        _ => throw new FormatException($"Unrecognized instruction: {instr}")
    }];
})
.ToList();

var cache = new Dictionary<string, Position>();


var count = 0;

foreach (var i in items)
{
    try
    {   
    var p =Find(i.Id, 0, []);
    
    }
    catch
    {
        Console.WriteLine($"can't find: {i.Id} {++count}");
    }
}
foreach (var i in items.Select(x => x.Value).OfType<From>().ToList())
{
    try
    {   
    var p =Find(i.FromId, 0, []);
    
    }
    catch
    {
        Console.WriteLine($"can't find: {i.Id} {++count}");
    }
}
foreach (var i in items.Select(x => x.Value).OfType<Between>().ToList())
{
    try
    {   
    var p =Find(i.LeftId, 0, []);


  
    }
    catch
    {
        Console.WriteLine($"can't find: {i.LeftId} {++count}");
    }

        try
    {   


    var p =Find(i.RightId, 0, []);
  
    }
    catch
    {
        Console.WriteLine($"can't find: {i.RightId} {++count}");
    }
}
var pos =Find("X", 0, []);
Console.WriteLine($"Part 1: {pos.X},{pos.Y}"); // 19959,11185

Position Find(string id, int index, HashSet<string> visited)
{
    //Console.WriteLine($"Looking for: {id}");

    if (cache.TryGetValue(id, out Position? value))
    {
        //Console.WriteLine($"cached {id}");
        return value;
    }

    Position FindCached(string id, int index, HashSet<string> visited)
    {
        if (cache.TryGetValue(id, out Position? value))
        {
            //Console.WriteLine($"cached {id}");
            return value;
        }
        var position = Find(id, index, visited);
       // Console.WriteLine($"Found: {id}");
        cache.Add(id, position);
        return position;
    }

    var instrs = items.Where(x => x.Id == id).ToList();
    var froms = items.Select(x => x.Value).OfType<From>().Where(x => x.FromId == id)
        .Where(x => !instrs.Select(y => y.Id).Contains(x.Id))
        .Select(f => (Instruction) new From(f.FromId, new Position(-f.Position.X, -f.Position.Y), f.Id));
    
    var betweensLeft = items.Select(x => x.Value).OfType<Between>()
        .Where(x => x.LeftId == id)
        .Select(b => (Instruction)new Between(b.Id, b.LeftId, b.RightId));
    
    var betweensRight = items.Select(x => x.Value).OfType<Between>()
        .Where(x => x.RightId == id)
        .Select(b => (Instruction)new Between(b.Id, b.LeftId, b.RightId));

    var all = instrs.Concat(froms).Concat(betweensRight).Concat(betweensLeft).ToList();
    var newIndex = index + 1;
    
    foreach (var instr in all)
    {
        
      
        try
        {
            switch (instr)
            {
                case Between b:
                {
                    if (visited.Contains(b.ToString()))
                    {
                        throw new Exception($"visited {b.ToString()}");
                    }
                    var newVisited = new HashSet<string>(visited);
                    newVisited.Add(b.ToString());
                   // Console.WriteLine($"{newIndex}: {instr}");
                    var left = FindCached(b.LeftId, newIndex, newVisited);
                    var right = FindCached(b.RightId, newIndex, newVisited);
                    var x = right.X + ((left.X - right.X) / 2);
                    var y = right.Y + ((left.Y - right.Y) / 2);
                    var position = new Position(x, y);
                    return position;
                }
                case BetweenEnhanced b:
                {
                    if (visited.Contains(b.ToString()))
                    {
                        throw new Exception($"visited {b.ToString()}");
                    }
                   var newVisited = new HashSet<string>(visited);
                    newVisited.Add(b.ToString());
                    //Console.WriteLine($"{newIndex}: {instr}");
                    var rightId = FindCached(b.RightId, newIndex, newVisited);
                    var idPos = FindCached(b.Id, newIndex, newVisited);
                    var x = idPos.X - (rightId.X - idPos.X);
                    var y = idPos.Y - (rightId.Y - idPos.Y);
                    var position = new Position(x, y);
                    return position;
                }
                case At a:
                {
                   // Console.WriteLine($"{newIndex}: {instr} Id: {id}");
                    return a.Position;
                }
                case From f:
                {
                    if (visited.Contains(f.ToString()))
                    {
                        throw new Exception($"visited: {f.ToString()}");
                    }
                     var newVisited = new HashSet<string>(visited);
                    newVisited.Add(f.ToString());
                  //  Console.WriteLine($"{newIndex}: {instr}");
                    var from = FindCached(f.FromId, newIndex, newVisited);
                    var fPos = f.Position;
                    var x = from.X + fPos.X;
                    var y = from.Y + fPos.Y;
                    var position = new Position(x, y);
                    return position;
                }
                default:
                    throw new InvalidOperationException($"Unhandled instruction: {instr}");
            }
        }
        catch (Exception e)
        {
          // Console.WriteLine(e.Message);
            continue;
        }
    }

    throw new Exception("Out of options");
}

record Position(int X, int Y);

record Between (string Id, string LeftId, string RightId)
{
    public override string ToString() => $"{Id} {LeftId} between {RightId}";
}
record BetweenEnhanced (string Id, string LeftId, string RightId)
{
    public override string ToString() => $"{Id} {LeftId} between enhanced {RightId}";
}
record At(string Id, Position Position)
{
    public override string ToString() => $"{Id} x={Position.X} y={Position.Y}";
}
record From(string Id, Position Position, string FromId)
{
    public override string ToString() => $"{Id} x={Position.X} y={Position.Y} from {FromId}";
}

readonly union Instruction(At, From, Between, BetweenEnhanced)
{
    public string Id => this switch
    {
        At a      => a.Id,
        From f    => f.Id,
        Between b => b.Id,
        BetweenEnhanced b => b.Id
    };
    public override string ToString() => Value?.ToString() ?? "";
}
