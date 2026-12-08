1;

% parse a coordinate pair
function point = parse_point(text)
    point = str2double(strsplit(text, ","));
end

% read the input and collect all location names
function [instructions, names] = read_input(path)
    content = fileread(path);
    lines = strsplit(strtrim(content), "\n");

    instructions = {};
    names = {};

    for i = 1:numel(lines)
        words = strsplit(strtrim(lines{i}));

        instructions{end + 1} = words;

        names{end + 1} = words{1};

        if strcmp(words{3}, "between")
            names{end + 1} = words{4};
            names{end + 1} = words{6};

        elseif ~strcmp(words{3}, "at")
            names{end + 1} = words{5};
        end
    end

    names = unique(names);
end

% construct the linear equation system
function [A, B] = build_system(instructions, index)
    m = numel(instructions);
    n = index.Count;

    A = zeros(m, n);
    B = zeros(m, 2);

    for i = 1:m
        words = instructions{i};

        node = index(words{1});
        keyword = words{3};

        if strcmp(keyword, "at")
            % node = point
            A(i, node) = 1;
            B(i, :) = parse_point(words{4});

        elseif strcmp(keyword, "between")
            % 2 * node - first - second = 0
            first = index(words{4});
            second = index(words{6});

            A(i, node) = 2;
            A(i, first) = A(i, first) - 1;
            A(i, second) = A(i, second) - 1;

        else
            % node - reference = offset
            reference = index(words{5});

            A(i, node) = 1;
            A(i, reference) = A(i, reference) - 1;

            B(i, :) = parse_point(keyword);
        end
    end
end

% solve the system and find the coordinates of X
function point = solve_part2(instructions, names)
    n = numel(names);

    % assign a matrix column to each location
    index = containers.Map(names, num2cell(1:n));

    [A, B] = build_system(instructions, index);

    % reduce the augmented matrix
    [R, pivots] = rref([A, B]);

    % find the row corresponding to X
    row = find(pivots == index("X"), 1);

    % verify that X is uniquely determined
    if any(pivots > n) || isempty(row) ...
            || nnz(abs(R(row, 1:n)) > 1e-9) ~= 1
        error("X cannot be uniquely determined");
    end

    point = R(row, n + 1:n + 2);
end

% main
[instructions, names] = read_input("input.txt");

point = solve_part2(instructions, names);

printf("%.0f,%.0f\n", point(1), point(2));