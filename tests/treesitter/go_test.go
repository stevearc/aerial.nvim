package main

func fn_1() {}

type st_1 struct{}

func (st_1) Meth_1() {}

type MyInterface interface{}

var top int
var (
	first, second = 1, 2
)
const (
	_, red, blue = 0, 1, 2
)

type Point struct {
	X, Y int
	_    byte
}

func localOnly() {
	const scale = 2
	var size = scale
	_ = size
}
