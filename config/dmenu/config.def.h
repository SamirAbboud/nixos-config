/* See LICENSE file for copyright and license details. */
/* Default settings; can be overriden by command line. */

static int topbar = 1;                      /* -b  option; if 0, dmenu appears at bottom     */
static int centered = 1;                    /* -c option; centers dmenu on screen */
static int min_width = 700;                 /* minimum width when centered */
static int dmw = 0;                         /* -W option; make dmenu this wide */
static unsigned int lineheight = 0;         /* -h option; minimum height of a menu line */
static unsigned int min_lineheight = 8;
static int fuzzy = 1;                       /* -F option; if 0, dmenu doesn't use fuzzy matching */
/* -fn option overrides fonts[0]; default X11 font or font set */
static const char *fonts[] = {
	"JetBrainsMono Nerd Font:size=16"
};
static const char *prompt      = NULL;      /* -p  option; prompt to the left of input field */
static const char *colors[SchemeLast][2] = {
	/*     fg         bg       */
  [SchemeNorm] = { "#7dcfff", "#24283b" },
  [SchemeSel]  = { "#000000", "#7aa2f7" },
  [SchemeOut]  = { "#000000", "#7dcfff" },
  [SchemeBorder] = { "#bb9af7", "#bb9af7" },
};
/* -l option; if nonzero, dmenu uses vertical list with given number of lines */
static unsigned int lines      = 10;

/* Size of the window border */
static unsigned int border_width = 2;

/*
 * Characters not considered part of a word while deleting words
 * for example: " /?\"&[]"
 */
static const char worddelimiters[] = " ";
