#include <stdint.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static int rows, cols;
static int64_t total_tile_count;
static char grid[256][256];
static int damaged_row[4096], damaged_col[4096], damaged_count;
static unsigned char visited[256][256];

typedef struct {
    char character;
    bool left, right, up, down;
} Connections;

static Connections connections(char c) {
    Connections k = {c, false, false, false, false};
    if (c == '|') k.up = k.down = true;
    if (c == '-') k.left = k.right = true;
    if (c == 'F') k.right = k.down = true;
    if (c == '7') k.left = k.down = true;
    if (c == 'L') k.right = k.up = true;
    if (c == 'J') k.left = k.up = true;
    return k;
}

typedef struct {
    Connections top, left, centre, right, bottom;
} Chunk;

static Chunk get_chunk(int row, int col) {
    char top = row > 0 ? grid[row - 1][col] : '#';
    char left = col > 0 ? grid[row][col - 1] : '#';
    char right = col + 1 < cols ? grid[row][col + 1] : '#';
    char bottom = row + 1 < rows ? grid[row + 1][col] : '#';
    return (Chunk){connections(top), connections(left), connections(grid[row][col]), connections(right), connections(bottom)};
}

static bool check_for_cycle(int start_row, int start_col) {
    memset(visited, 0, sizeof(visited));
    int visited_count = 0;
    int row = start_row, col = start_col;
    int previous = -1;

    for (;;) {
        if (visited[row][col]) return true;
        visited[row][col] = 1;
        if (++visited_count == total_tile_count) return false;

        char c = grid[row][col];
        if (c == '.') return false;
        Connections k = connections(c);

        if (k.up && previous != 1) {
            if (row == 0) return false;
            row--;
            previous = 0;
        } else if (k.down && previous != 0) {
            if (row + 1 >= rows) return false;
            row++;
            previous = 1;
        } else if (k.right && previous != 3) {
            if (col + 1 >= cols) return false;
            col++;
            previous = 2;
        } else if (k.left && previous != 2) {
            if (col == 0) return false;
            col--;
            previous = 3;
        } else {
            return false;
        }
    }
}

static bool compatible_vertical(Chunk c) {
    return (c.top.character == '.' || c.top.down) && (c.bottom.character == '.' || c.bottom.up)
        && (c.left.character == '.' || !c.left.right) && (c.right.character == '.' || !c.right.left);
}
static bool compatible_horizontal(Chunk c) {
    return (c.left.character == '.' || c.left.right) && (c.right.character == '.' || c.right.left)
        && (c.top.character == '.' || !c.top.down) && (c.bottom.character == '.' || !c.bottom.up);
}
static bool compatible_f(Chunk c) {
    return (c.left.character == '.' || !c.left.right) && (c.right.character == '.' || c.right.left)
        && (c.bottom.character == '.' || c.bottom.up) && (c.top.character == '.' || !c.top.down);
}
static bool compatible_seven(Chunk c) {
    return (c.left.character == '.' || c.left.right) && (c.right.character == '.' || !c.right.left)
        && (c.bottom.character == '.' || c.bottom.up) && (c.top.character == '.' || !c.top.down);
}
static bool compatible_l(Chunk c) {
    return (c.left.character == '.' || !c.left.right) && (c.right.character == '.' || c.right.left)
        && (c.bottom.character == '.' || !c.bottom.up) && (c.top.character == '.' || c.top.down);
}
static bool compatible_j(Chunk c) {
    return (c.left.character == '.' || c.left.right) && (c.right.character == '.' || !c.right.left)
        && (c.bottom.character == '.' || !c.bottom.up) && (c.top.character == '.' || c.top.down);
}

static bool pass2(int index) {
    if (index == damaged_count) return true;

    int row = damaged_row[index], col = damaged_col[index];
    Chunk chunk = get_chunk(row, col);

    static const char order[] = {'|', '-', 'F', '7', 'L', 'J'};
    for (int i = 0; i < 6; i++) {
        char character = order[i];
        bool compatible;
        if (character == '|') compatible = compatible_vertical(chunk);
        else if (character == '-') compatible = compatible_horizontal(chunk);
        else if (character == 'F') compatible = compatible_f(chunk);
        else if (character == '7') compatible = compatible_seven(chunk);
        else if (character == 'L') compatible = compatible_l(chunk);
        else compatible = compatible_j(chunk);

        if (!compatible) continue;
        grid[row][col] = character;

        if (check_for_cycle(row, col)) {
            grid[row][col] = '.';
            continue;
        }

        if (pass2(index + 1)) return true;
    }

    grid[row][col] = '.';
    return false;
}

static int get_obstruction_count(void) {
    int count = 0;
    for (int row = 0; row < rows; row++)
        for (int col = 0; col < cols; col++)
            count += grid[row][col] == '#';
    return count;
}

static int pass(void) {
    int changes = 0;
    for (int row = 0; row < rows; row++) {
        for (int col = 0; col < cols; col++) {
            if (grid[row][col] != '.') continue;
            Chunk c = get_chunk(row, col);

            static const char order[] = {'|', '-', 'F', '7', 'L', 'J'};
            for (int i = 0; i < 6; i++) {
                char character = order[i];
                bool compatible;
                if (character == '|') {
                    compatible = (c.top.down && c.bottom.up)
                        || (c.left.character != '.' && !c.left.right && c.right.character != '.' && !c.right.left);
                } else if (character == '-') {
                    compatible = (c.left.right && c.right.left)
                        || (c.top.character != '.' && !c.top.down && c.bottom.character != '.' && !c.bottom.up);
                } else if (character == 'F') {
                    compatible = (c.right.left && c.bottom.up)
                        || (c.top.character != '.' && !c.top.down && c.left.character != '.' && !c.left.right);
                } else if (character == 'J') {
                    compatible = (c.left.right && c.top.down)
                        || (c.bottom.character != '.' && !c.bottom.up && c.right.character != '.' && !c.right.left);
                } else if (character == '7') {
                    compatible = (c.left.right && c.bottom.up)
                        || (c.top.character != '.' && !c.top.down && c.right.character != '.' && !c.right.left);
                } else {
                    compatible = (c.right.left && c.top.down)
                        || (c.bottom.character != '.' && !c.bottom.up && c.left.character != '.' && !c.left.right);
                }

                if (compatible) {
                    grid[row][col] = character;
                    changes++;
                    break;
                }
            }
        }
    }
    return changes;
}

static int64_t calculate_score(void) {
    int64_t score = 0;
    for (int row = 0; row < rows; row++) {
        for (int col = 0; col < cols; col++) {
            int cost = 0;
            if (grid[row][col] == '|') cost = 2;
            else if (grid[row][col] == '-') cost = 3;
            else if (grid[row][col] == 'F') cost = 5;
            else if (grid[row][col] == '7') cost = 7;
            else if (grid[row][col] == 'L') cost = 11;
            else if (grid[row][col] == 'J') cost = 13;
            score += (int64_t)cost * (1 + row + col * 1000);
        }
    }
    return score;
}

static void find_damaged(void) {
    damaged_count = 0;
    for (int row = 0; row < rows; row++)
        for (int col = 0; col < cols; col++)
            if (grid[row][col] == '.') {
                damaged_row[damaged_count] = row;
                damaged_col[damaged_count] = col;
                damaged_count++;
            }
}

static double elapsed_seconds(struct timespec start, struct timespec end) {
    return (end.tv_sec - start.tv_sec) + (end.tv_nsec - start.tv_nsec) / 1000000000.0;
}

int main(void) {
    FILE *file = fopen("../data.txt", "r");
    if (!file) { perror("../data.txt"); return 1; }

    memset(grid, '.', sizeof(grid));
    rows = 0;
    cols = 0;
    char line[512];
    while (fgets(line, sizeof(line), file)) {
        line[strcspn(line, "\r\n")] = '\0';
        int length = (int)strlen(line);
        if (cols == 0) cols = length;
        memcpy(grid[rows], line, (size_t)length);
        rows++;
    }
    fclose(file);

    int obstruction_count = get_obstruction_count();
    total_tile_count = (int64_t)rows * cols - obstruction_count;
    printf("Rows: %d Cols: %d Obstructions: %d Tiles: %lld\n", rows, cols, obstruction_count, (long long)total_tile_count);

    find_damaged();
    printf("All Damaged: %d\n", damaged_count);

    int total_changes = 0;
    for (;;) {
        int changes = pass();
        if (!changes) break;
        total_changes += changes;
    }

    printf("Changes: %d\n", total_changes);
    printf("Part 1: %lld\n", (long long)calculate_score());

    find_damaged();
    printf("All Damaged: %d\n", damaged_count);

    struct timespec start, end;
    clock_gettime(CLOCK_MONOTONIC, &start);
    pass2(0);
    clock_gettime(CLOCK_MONOTONIC, &end);

    find_damaged();
    printf("All Damaged: %d\n", damaged_count);
    printf("Part 2: %lld\n", (long long)calculate_score());
    printf("Part 2 Time: %.6f seconds\n", elapsed_seconds(start, end));
    return 0;
}
