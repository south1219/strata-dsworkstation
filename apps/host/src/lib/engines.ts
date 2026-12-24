import { useCallback, useEffect, useState } from 'react';
import { api } from './client';
import type { EngineList, InstalledEngine } from './engine-list';
import type { NativeJob } from './native';

export * from './engine-list';

/** The engine list from the host, read when the page opens and again after every switch or delete. */
export function useEngineList() {
  const [list, setList] = useState<EngineList | null>(null);
  const [failed, setFailed] = useState(false);
  const reload = useCallback(async () => {
    try {
      setList(await api.get<EngineList>('/api/engines'));
      setFailed(false);
    } catch {
      setFailed(true);
    }
  }, []);
  useEffect(() => { void reload(); }, [reload]);
  return { list, failed, reload };
}

/** Switch to (`use`) or delete (`remove`) an installed engine. Rejects with the host's plain sentence. */
export async function changeInstalledEngine(action: 'use' | 'remove', engine: InstalledEngine): Promise<void> {
  await api.post(`/api/engines/${action}`, { family: engine.family, folder: engine.folder });
}

/** Send a local engine package to the host's existing install-file job (the same path the first-run card uses). */
export async function uploadEngineFile(file: File): Promise<NativeJob> {
  const response = await fetch('/api/engine/from-file', { method: 'POST', headers: { 'x-file-name': file.name }, body: file });
  const body = await response.json().catch(() => ({})) as Partial<NativeJob> & { error?: string };
  if (!response.ok || typeof body.id !== 'string') throw new Error(body.error ?? `The file could not be used (${response.status}).`);
  return body as NativeJob;
}
