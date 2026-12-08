use std::collections::{HashMap, HashSet, VecDeque};
use std::fs;

type Graph = HashMap<usize, HashSet<usize>>;

// read the input and build an undirected graph
fn read_graph(path: &str) -> Graph {
    let content = fs::read_to_string(path).expect("failed to read input file");

    let mut graph = Graph::new();

    for line in content.lines() {
        let (left, right) = line.split_once('-').unwrap();

        let node: usize = left.parse().unwrap();

        for neighbor_str in right.split(',') {
            let neighbor: usize = neighbor_str.parse().unwrap();

            // insert the edge in both directions
            graph.entry(node).or_default().insert(neighbor);
            graph.entry(neighbor).or_default().insert(node);
        }
    }

    return graph;
}

// find the four corners of the square grid
fn find_corners(graph: &Graph) -> Vec<usize> {
    let mut corners: Vec<usize> = Vec::new();

    for (node, neighbors) in graph {
        // corner nodes have exactly two neighbors
        if neighbors.len() == 2 {
            corners.push(*node);
        }
    }

    return corners;
}

// calculate shortest distances from the starting node
fn bfs(graph: &Graph, start: usize) -> HashMap<usize, usize> {
    let mut queue: VecDeque<usize> = VecDeque::new();
    let mut distance: HashMap<usize, usize> = HashMap::new();

    queue.push_back(start);

    distance.insert(start, 0);

    while !queue.is_empty() {
        let node = queue.pop_front().unwrap();

        let neighbors = graph.get(&node).unwrap();

        // visit unvisited neighbors
        for neighbor in neighbors {
            if !distance.contains_key(neighbor) {
                queue.push_back(*neighbor);
                let current_distance = distance[&node];
                distance.insert(*neighbor, current_distance + 1);
            }
        }
    }

    return distance;
}

// find the node equidistant from all four corners
fn solve_part1(
    graph: &Graph,
    all_distance: &[HashMap<usize, usize>],
) -> usize {
    for (&node, _) in graph {
        let dist_from_corner_1 = all_distance[0].get(&node).unwrap();
        let dist_from_corner_2 = all_distance[1].get(&node).unwrap();
        let dist_from_corner_3 = all_distance[2].get(&node).unwrap();
        let dist_from_corner_4 = all_distance[3].get(&node).unwrap();

        if dist_from_corner_1 == dist_from_corner_2
            && dist_from_corner_2 == dist_from_corner_3
            && dist_from_corner_3 == dist_from_corner_4
        {
            return node;
        }
    }

    panic!("no center node found");
}

// calculate the relative coordinates of a node
fn relative_position(
    node: usize,
    distances_a: &HashMap<usize, usize>,
    distances_b: &HashMap<usize, usize>,
    side_length: usize,
) -> (isize, isize) {
    let da = distances_a[&node] as isize;
    let db = distances_b[&node] as isize;
    let l = side_length as isize;

    // derive coordinates from Manhattan distances
    let x = (da - db + l) / 2;
    let y = da - x;

    return (x, y);
}

// apply one of the eight possible orientations
fn transform(position: (isize, isize), orientation: usize) -> (isize, isize) {
    let (x, y) = position;

    match orientation {
        // rotations
        0 => (x, y),
        1 => (-y, x),
        2 => (-x, -y),
        3 => (y, -x),

        // reflections
        4 => (-x, y),
        5 => (-y, -x),
        6 => (x, -y),
        7 => (y, x),

        _ => unreachable!(),
    }
}

// determine the absolute coordinates of node 2026
fn solve_part2(
    corners: &[usize],
    all_distance: &[HashMap<usize, usize>],
) -> (isize, isize) {
    // select the first corner as the origin
    let distances_a = &all_distance[0];

    // find an adjacent corner
    let mut corner_b_index = 1;

    for i in 2..corners.len() {
        if distances_a[&corners[i]] < distances_a[&corners[corner_b_index]] {
            corner_b_index = i;
        }
    }

    let distances_b = &all_distance[corner_b_index];
    let side_length = distances_a[&corners[corner_b_index]];

    // calculate relative coordinates
    let p1 = relative_position(1, distances_a, distances_b, side_length);
    let p2 = relative_position(2, distances_a, distances_b, side_length);
    let p3 = relative_position(3, distances_a, distances_b, side_length);
    let target = relative_position(2026, distances_a, distances_b, side_length);

    // test all rotations and reflections
    for orientation in 0..8 {
        let (x1, y1) = transform(p1, orientation);
        let (x2, y2) = transform(p2, orientation);
        let (x3, y3) = transform(p3, orientation);

        // calculate the translation using node 1
        let tx = 47 - x1;
        let ty = 30 - y1;

        // verify the positions of nodes 2 and 3
        if (x2 + tx, y2 + ty) == (29, 59)
            && (x3 + tx, y3 + ty) == (56, 35)
        {
            // apply the same transformation to the target
            let (x, y) = transform(target, orientation);

            return (x + tx, y + ty);
        }
    }

    panic!("no valid orientation found");
}

fn main() {
    let graph = read_graph("input.txt");
    let corners = find_corners(&graph);

    let mut all_distance: Vec<HashMap<usize, usize>> = Vec::new();

    // calculate distances from all four corners
    for corner in &corners {
        all_distance.push(bfs(&graph, *corner));
    }

    // part 1
    let center = solve_part1(&graph, &all_distance);
    println!("{}", center);

    // part 2
    let (x, y) = solve_part2(&corners, &all_distance);
    println!("{},{}", x, y);
}