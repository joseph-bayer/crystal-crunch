#define PROGRAM_NAME "glass_first"
#define USAGE_OPTS "[-h|--help] x y width [cell_x cell_y]... in.2bpp in.tilemap in.attrmap in.gbcpal out.gbcpal"

// Reads the colour at the top-left pixel of the tilemap cell (x, y), in a picture `width` tiles wide
// cut by rgbgfx (tiles, tilemap, CGB attribute map, palettes), and writes the palettes with that
// colour moved to index 0 in every palette that has it. The picture is then cut again with these
// palettes (rgbgfx -c gbc:out.gbcpal), so that colour is the one sprites behind the background show
// through.
//
// For each further cell, the colour at its top-left pixel is moved to index 0 too, but only in that
// cell's own palette, which mustn't have the first colour (nor be another such cell's with another
// colour): so sprites behind the background show through it in that palette's tiles alone.

#include "common.h"

void parse_args(int argc, char *argv[]) {
	struct option long_options[] = {
		{"help", no_argument, 0, 'h'},
		{0}
	};
	for (int opt; (opt = getopt_long(argc, argv, "h", long_options)) != -1;) {
		switch (opt) {
		case 'h':
			usage_exit(0);
			break;
		default:
			usage_exit(1);
		}
	}
}

struct picture {
	uint8_t *tiles, *tilemap, *attrmap, *pals;
	long tiles_size, tilemap_size, attrmap_size, pals_size, width;
};

// The colour at the top-left pixel of cell (x, y), and the cell's palette
static uint16_t cell_colour(const struct picture *pic, long x, long y, long *pal_out) {
	long cell = y * pic->width + x;
	if (x < 0 || y < 0 || x >= pic->width || cell >= pic->tilemap_size || cell >= pic->attrmap_size) {
		error_exit("Cell (%ld, %ld) is outside the %ld-tile-wide map\n", x, y, pic->width);
	}
	uint8_t attr = pic->attrmap[cell];
	long tile = pic->tilemap[cell] + (attr & 0x08 ? 0x100 : 0); // VRAM bank 1's tiles follow bank 0's
	int row = attr & 0x40 ? 7 : 0; // Y flip
	int bit = attr & 0x20 ? 0 : 7; // X flip
	if ((tile + 1) * 16 > pic->tiles_size) {
		error_exit("Cell (%ld, %ld)'s tile $%lx is not in the tiles\n", x, y, tile);
	}
	uint8_t low = pic->tiles[tile * 16 + row * 2], high = pic->tiles[tile * 16 + row * 2 + 1];
	int index = ((low >> bit) & 1) | (((high >> bit) & 1) << 1);
	long pal = attr & 0x07;
	if ((pal + 1) * 8 > pic->pals_size) {
		error_exit("Cell (%ld, %ld)'s palette %ld is not in the palettes\n", x, y, pal);
	}
	*pal_out = pal;
	return pic->pals[pal * 8 + index * 2] | pic->pals[pal * 8 + index * 2 + 1] << 8;
}

// Index of colour c in palette p, or -1
static int find_colour(const struct picture *pic, long p, uint16_t c) {
	for (int i = 0; i < 4; i++) {
		if ((pic->pals[p * 8 + i * 2] | pic->pals[p * 8 + i * 2 + 1] << 8) == c) {
			return i;
		}
	}
	return -1;
}

// Swap colour i of palette p with colour 0
static void to_front(struct picture *pic, long p, int i) {
	uint8_t *colors = &pic->pals[p * 8];
	uint8_t lo = colors[0], hi = colors[1];
	colors[0] = colors[i * 2];
	colors[1] = colors[i * 2 + 1];
	colors[i * 2] = lo;
	colors[i * 2 + 1] = hi;
}

int main(int argc, char *argv[]) {
	parse_args(argc, argv);
	argc -= optind;
	argv += optind;
	if (argc < 8 || (argc - 8) % 2) {
		usage_exit(1);
	}
	int cells = (argc - 8) / 2;
	int files = 3 + cells * 2;

	struct picture pic;
	long x = strtol(argv[0], NULL, 0), y = strtol(argv[1], NULL, 0);
	pic.width = strtol(argv[2], NULL, 0);
	if (pic.width <= 0) {
		error_exit("The map's width must be positive\n");
	}
	pic.tiles = read_u8(argv[files], &pic.tiles_size);
	pic.tilemap = read_u8(argv[files + 1], &pic.tilemap_size);
	pic.attrmap = read_u8(argv[files + 2], &pic.attrmap_size);
	pic.pals = read_u8(argv[files + 3], &pic.pals_size);
	if (pic.pals_size % 8) {
		error_exit("%s is not whole palettes of 4 colours\n", argv[files + 3]);
	}

	long glass_pal;
	uint16_t glass = cell_colour(&pic, x, y, &glass_pal);
	long *cell_pals = xmalloc(sizeof(*cell_pals) * (cells + 1));
	uint16_t *cell_colours = xmalloc(sizeof(*cell_colours) * (cells + 1));
	for (int c = 0; c < cells; c++) {
		long cx = strtol(argv[3 + c * 2], NULL, 0), cy = strtol(argv[4 + c * 2], NULL, 0);
		cell_colours[c] = cell_colour(&pic, cx, cy, &cell_pals[c]);
		if (find_colour(&pic, cell_pals[c], glass) >= 0) {
			error_exit("Cell (%ld, %ld)'s palette has the first cell's colour\n", cx, cy);
		}
		for (int d = 0; d < c; d++) {
			if (cell_pals[d] == cell_pals[c] && cell_colours[d] != cell_colours[c]) {
				error_exit("Cell (%ld, %ld)'s palette is an earlier cell's, with another colour\n", cx, cy);
			}
		}
	}

	for (long p = 0; p < pic.pals_size / 8; p++) {
		int i = find_colour(&pic, p, glass);
		if (i > 0) {
			to_front(&pic, p, i);
		}
	}
	for (int c = 0; c < cells; c++) {
		int i = find_colour(&pic, cell_pals[c], cell_colours[c]);
		if (i > 0) {
			to_front(&pic, cell_pals[c], i);
		}
	}

	free(cell_pals);
	free(cell_colours);
	write_u8(argv[files + 4], pic.pals, pic.pals_size);
	free(pic.tiles);
	free(pic.tilemap);
	free(pic.attrmap);
	free(pic.pals);
	return 0;
}
