package main

import (
	"cmp"
	"fmt"
	"maps"
	"os"
	"slices"
	"strconv"
	"strings"
)

func main() {
	data, _ := os.ReadFile("input-large.txt")

	counts := map[int]int{}
	for _, field := range strings.Fields(string(data)) {
		n, _ := strconv.Atoi(field)
		counts[n]++
	}

	nums := slices.SortedFunc(maps.Keys(counts), func(a, b int) int {
		return cmp.Compare(counts[b], counts[a])
	})

	product := 1
	for _, n := range nums[:3] {
		product *= n
	}
	fmt.Println(product)
}
