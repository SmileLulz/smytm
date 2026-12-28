package cmd

import (
	"fmt"
	"runtime"
)

func versionString() string {
	return fmt.Sprintf(
		"smytm %s\ncommit %s\nbuilt %s\ngo %s %s/%s",
		Version,
		Commit,
		BuildDate,
		runtime.Version(),
		runtime.GOOS,
		runtime.GOARCH,
	)
}
