"""A POP-11 interpreter in Python, enough to run classic AI teaching programs

POP-11 was the teaching language of Poplog, used for AI courses at Sussex, Birmingham and elsewhere from the 1980s. `pop11` runs POP-11 programs in Python, with the features those programs used most: list syntax, the `matches` pattern matcher, dynamic scope, and Poplog's `readline` and `datafile`."""

# - title: Top-level API

__version__ = "0.1.2"

from .interp import *
from . import library
