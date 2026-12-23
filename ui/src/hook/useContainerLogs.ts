import { useEffect, useMemo, useState } from "react";
import { createDockerDesktopClient } from "@docker/extension-api-client";

const useCreateDockerDesktopClient = () => useMemo(() => createDockerDesktopClient(), []);

export const useContainerLogs = (containerId: string | undefined) => {
  const [lines, setLines] = useState<string[]>([]);
  const [isStreaming, setIsStreaming] = useState(false);
  const client = useCreateDockerDesktopClient();

  useEffect(() => {
    if (!containerId) return;

    setLines([]);
    setIsStreaming(true);
    // Separate buffers, so that partial stdout and stderr lines do not mix
    const buffers = { stdout: "", stderr: "" };

    const process = client.docker.cli.exec("logs", [
      "--tail",
      "100",
      "-f",
      containerId,
    ], {
      stream: {
        onError(error) {
          console.error("Log stream error", error);
          setIsStreaming(false);
        },
        onOutput(data) {
          const source = data.stderr ? "stderr" : "stdout";
          buffers[source] += data[source] ?? "";
          const ansiRegex = /\x1b\[[0-9;]*[a-zA-Z]/g;
          const cleaned = buffers[source].replace(ansiRegex, "");
          const parts = cleaned.split("\n");
          buffers[source] = parts.pop() ?? "";
          if (parts.length > 0) {
            setLines((prev) => [...prev, ...parts].slice(-500));
          }
        },
      },
    });

    return () => {
      process.close();
      setIsStreaming(false);
    };
  }, [containerId, client]);

  return { lines, isStreaming };
};
