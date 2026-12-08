1;

% parse a coordinate pair
function point = parse_point(text)
    point = str2double(strsplit(text, ","));
end

% read and parse instructions from the input file
function instructions = read_input(path)
    content = fileread(path);
    lines = strsplit(strtrim(content), "\n");

    instructions = containers.Map();

    for i = 1:numel(lines)
        words = strsplit(strtrim(lines{i}));

        name = words{1};
        keyword = words{3};

        if strcmp(keyword, "at")
            instruction = struct(
                "type", "at",
                "point", parse_point(words{4})
            );

        elseif strcmp(keyword, "between")
            instruction = struct(
                "type", "between",
                "first", words{4},
                "second", words{6}
            );

        else
            instruction = struct(
                "type", "from",
                "offset", parse_point(keyword),
                "reference", words{5}
            );
        end

        instructions(name) = instruction;
    end
end

% recursively resolve the coordinates of a location
function point = resolve(instructions, name)
    instruction = instructions(name);

    switch instruction.type
        case "at"
            % return the known coordinates
            point = instruction.point;

        case "from"
            % resolve the reference and apply the offset
            reference = resolve(instructions, instruction.reference);
            point = reference + instruction.offset;

        case "between"
            % resolve both references and calculate the midpoint
            first = resolve(instructions, instruction.first);
            second = resolve(instructions, instruction.second);

            point = (first + second) / 2;
    end
end

% solve part 1
function solve_part1(instructions)
    shovel = resolve(instructions, "SHOVEL");

    printf("%d,%d\n", shovel(1), shovel(2));
end

% main
instructions = read_input("input.txt");
solve_part1(instructions);