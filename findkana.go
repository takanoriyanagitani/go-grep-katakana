package findkana

import (
	"context"
)

type SmallChunk [128]byte

type SmallFinder func(context.Context, SmallChunk) (found bool, err error)
