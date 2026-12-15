// Command app is an example. Rename the module in go.mod.
package main

import "fmt"

// Add returns the sum of two integers.
func Add(a, b int) int { return a + b }

func main() { fmt.Println(Add(2, 3)) }
