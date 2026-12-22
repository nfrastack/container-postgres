// SPDX-FileCopyrightText: © 2026 Nfrastack <code@nfrastack.com>
//
// SPDX-License-Identifier: MIT

// Usage: nfx postgres replication-hba [ensure|remove]
package main

import (
	"fmt"
	"os"
	"strings"
)

func main() {
	action := "ensure"
	if len(os.Args) > 1 && os.Args[1] != "" {
		action = os.Args[1]
	}

	hba := os.Getenv("HBA_FILE")
	if hba == "" {
		fail("HBA_FILE is required")
	}
	user := os.Getenv("REPLICATION_USER")
	if user == "" {
		fail("REPLICATION_USER is required")
	}
	allow := "0.0.0.0/0"
	if v := os.Getenv("REPLICATION_IP_ALLOW"); v != "" {
		allow = v
	}
	line := fmt.Sprintf("host replication %s %s md5", user, allow)

	if _, err := os.Stat(hba); err != nil {
		if os.IsNotExist(err) {
			return
		}
		fail("stat %s: %v", hba, err)
	}

	switch action {
	case "ensure":
		if err := ensure(hba, line); err != nil {
			fail("%v", err)
		}
	case "remove":
		if err := removeLine(hba, line); err != nil {
			fail("%v", err)
		}
	default:
		fmt.Fprintf(os.Stderr, "usage: %s [ensure|remove]\n", os.Args[0])
		os.Exit(2)
	}
}

func fail(format string, a ...any) {
	fmt.Fprintf(os.Stderr, format+"\n", a...)
	os.Exit(1)
}

func hasLine(data, line string) bool {
	for _, l := range strings.Split(data, "\n") {
		if l == line {
			return true
		}
	}
	return false
}

func ensure(path, line string) error {
	data, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	if hasLine(string(data), line) {
		return nil
	}
	f, err := os.OpenFile(path, os.O_APPEND|os.O_WRONLY, 0)
	if err != nil {
		return err
	}
	defer f.Close()
	prefix := ""
	if len(data) > 0 && data[len(data)-1] != '\n' {
		prefix = "\n"
	}
	_, err = f.WriteString(prefix + line + "\n")
	return err
}

func removeLine(path, line string) error {
	info, err := os.Stat(path)
	if err != nil {
		return err
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	lines := strings.Split(string(data), "\n")
	if len(lines) > 0 && lines[len(lines)-1] == "" {
		lines = lines[:len(lines)-1]
	}
	out := make([]string, 0, len(lines))
	for _, l := range lines {
		if l != line {
			out = append(out, l)
		}
	}
	var body string
	if len(out) > 0 {
		body = strings.Join(out, "\n") + "\n"
	}
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_TRUNC, info.Mode().Perm())
	if err != nil {
		return err
	}
	defer f.Close()
	_, err = f.WriteString(body)
	return err
}
