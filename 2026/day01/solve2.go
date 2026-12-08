package main

import (
	"cmp"
	"fmt"
	"log"
	"maps"
	"os"
	"slices"
	"strconv"
	"strings"
)

func main() {
	data, err := os.ReadFile("input-large.txt")
	if err != nil {
		log.Fatal(err)
	}

	counts := map[int]int{}
	for _, field := range strings.Fields(string(data)) {
		n, err := strconv.Atoi(field)
		if err != nil {
			log.Fatal(err)
		}
		counts[n]++
	}

	nums := slices.SortedFunc(maps.Keys(counts), func(a, b int) int {
		return cmp.Compare(counts[a], counts[b])
	})

	product := 1
	for _, n := range nums[:3] {
		product *= n
	}
	fmt.Println(product)
}
