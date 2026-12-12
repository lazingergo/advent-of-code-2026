import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class InputReader {

    static Map<Character, Room> readInput(String path) throws IOException {
        List<String> lines = Files.readAllLines(Path.of(path));

        Map<Character, Room> rooms = new HashMap<>();

        int i = 0;

        while (i < lines.size()) {

            // skip empty lines
            if (lines.get(i).isBlank()) {
                i++;
                continue;
            }

            // read room name
            char name = lines.get(i++).charAt(6); // Room "X"

            // skip empty lines
            while (i < lines.size() && lines.get(i).isBlank()) {
                i++;
            }

            // matrix size
            int size = lines.get(i).length();

            char[][] recursive = new char[size][size];
            char[][] mundane = new char[size][size];

            // read matrix
            for (int row = 0; row < size; row++) {
                recursive[row] = lines.get(i++).toCharArray();
            }

            // skip empty line between matrices
            while (i < lines.size() && lines.get(i).isBlank()) {
                i++;
            }

            // read mundane matrix
            for (int row = 0; row < size; row++) {
                mundane[row] = lines.get(i++).toCharArray();
            }

            rooms.put(name, new Room(name, recursive, mundane));
        }

        return rooms;
    }

}
