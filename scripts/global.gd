extends Node

enum PIECE_TYPES {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK,
	EMPTY
}

# not used for now
enum PROMOTION_OPTIONS {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK
}

enum PIECE_TEAM { WHITE, BLACK, NEUTRAL }

enum PLAYER_TEAM { WHITE, BLACK }
var player_team = PLAYER_TEAM.WHITE

enum PLAYER_2_TEAM { WHITE, BLACK }
var player_2_team = PLAYER_2_TEAM.BLACK

enum PLAYER_2_TYPE { HUMAN, AI }
var player_2_type = PLAYER_2_TYPE.AI
