use std::collections::{HashMap, HashSet, VecDeque};
use std::fs;

type Graph = HashMap<usize, HashSet<usize>>;

fn read_graph(path: &str) -> Graph {
    let content = fs::read_to_string(path).expect("failed to read input file");

    let mut graph = Graph::new();

    for line in content.lines() {
        let (left, right) = line.split_once('-').unwrap();

        let node: usize = left.parse().unwrap();

        for neighbor_str in right.split(',') {
            let neighbor: usize = neighbor_str.parse().unwrap();
            graph.entry(node).or_default().insert(neighbor);
            graph.entry(neighbor).or_default().insert(node);
        }
    }

    return graph;
}

fn find_corners(graph: &Graph) -> Vec<usize> {
    let mut corners: Vec<usize> = Vec::new();

    for (node, neighbors) in graph {
        if neighbors.len() == 2 {
            corners.push(*node);
        }
    }

    return corners;
}

fn bfs(graph: &Graph, start: usize) -> HashMap<usize, usize> {
    let mut queue: VecDeque<usize> = VecDeque::new();
    let mut distance: HashMap<usize, usize> = HashMap::new();

    queue.push_back(start);

    distance.insert(start, 0);

    while !queue.is_empty() {
        let node = queue.pop_front().unwrap();

        let neighbors = graph.get(&node).unwrap();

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

fn main() {
    let graph = read_graph("input.txt");

    let corners = find_corners(&graph);

    let mut all_distance: Vec<HashMap<usize, usize>> = Vec::new();

    for corner in corners {
        all_distance.push(bfs(&graph, corner));
    }

    for (node, _) in graph {
        let dist_from_corner_1 = all_distance[0].get(&node).unwrap();
        let dist_from_corner_2 = all_distance[1].get(&node).unwrap();
        let dist_from_corner_3 = all_distance[2].get(&node).unwrap();
        let dist_from_corner_4 = all_distance[3].get(&node).unwrap();

        if dist_from_corner_1 == dist_from_corner_2
            && dist_from_corner_2 == dist_from_corner_3
            && dist_from_corner_3 == dist_from_corner_4
        {
            println!("{}", node);
            break;
        }
    }
}
