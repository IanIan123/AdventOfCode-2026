#!/usr/bin/env dotnet
#:property TargetFramework=net11.0
#:property LangVersion=15.0

string[] input = File.ReadAllLines("data.txt");

var statements = new List<Statement>();

foreach (var item in input)
{
    var trimmed = item[(item.IndexOf(" = ") + 3)..];
    var parts = trimmed.Split(" if ");
    var conditionStr = parts.Length > 1 ? parts[1].Split(" ") : [];
    Func<long, bool>? condition = null;
    if (conditionStr.Length > 0)
    {
        var conditionConstant = long.Parse(conditionStr[2]);
        condition = conditionStr[1] == "<" ?
            x => x < conditionConstant :
            x => x > conditionConstant;
    }

    var calcStr = parts[0].Split(" ");
    var isAddition = calcStr[1] == "+";
    var calcConstant = long.Parse(calcStr[isAddition ? 2 : 0]);
    Func<long, long> calc = isAddition ?
        x => x + calcConstant :
        x => calcConstant - x;

    Console.WriteLine($"trimmed: {trimmed}    IsAddition: {isAddition} Constant: {calcConstant}");


    var statement = new Statement(calc, condition);
    statements.Add(statement);
}

var acc = 2026L;

foreach (var item in statements)
{
    var evalute = item.Condition?.Invoke(acc) ?? true;
    Console.WriteLine($"acc: {acc} Evaluate: {evalute}");
    if (evalute)
    {
        acc = item.Calculation(acc);
    }
}

Console.WriteLine($"Part 1: {acc}");


record Statement(Func<long, long> Calculation, Func<long, bool>? Condition);