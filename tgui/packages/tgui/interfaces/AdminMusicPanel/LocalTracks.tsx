import { useEffect, useRef, useState } from 'react';
import { useBackend } from '../../backend';
import { Button } from '../../components';

export function LocalTracks() {
  const { act, data } = useBackend<{ upload_ack?: string; selected_tier_id: string }>();
  const pending = useRef<{ id: string; done: (ok: boolean) => void }>();
  const running = useRef(false);
  const scene = useRef(data.selected_tier_id);
  scene.current = data.selected_tier_id;
  const [status, setStatus] = useState('');
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    const next = pending.current;
    if (next && (data.upload_ack === next.id || data.upload_ack === 'error')) {
      next.done(data.upload_ack === next.id);
    }
  }, [data.upload_ack]);
  useEffect(() => () => {
    running.current = false;
    pending.current?.done(false);
  }, []);

  const upload = async (files: File[]) => {
    if (running.current || !files.length) return;
    const target = scene.current;
    running.current = true;
    setBusy(true);
    let count = 0;
    for (const file of files) {
      if (!running.current || target !== scene.current) break;
      const title = file.webkitRelativePath || file.name;
      if (!/\.(mp3|wav|ogg)$/i.test(title) || file.size > 12 * 1024 * 1024 || !file.size) continue;
      const key = Date.now() + '-' + Math.floor(Math.random() * 100000);
      const encoded = await new Promise<string>((resolve) => {
        const reader = new FileReader();
        reader.onload = () => resolve(String(reader.result).split(',')[1] || '');
        reader.onerror = () => resolve('');
        reader.readAsDataURL(file);
      });
      const size = 16384;
      for (let offset = 0; offset < encoded.length; offset += size) {
        if (!running.current || target !== scene.current) break;
        const index = offset / size;
        const last = offset + size >= encoded.length;
        setStatus(title + ' ' + Math.floor(100 * offset / encoded.length) + '%');
        const ok = await new Promise<boolean>((resolve) => {
          const timer = setTimeout(() => resolve(false), 30000);
          pending.current = { id: key + '-' + index, done: (success) => {
            clearTimeout(timer);
            resolve(success);
          }};
          act('upload_part', {
            key, index, last, chunk: encoded.slice(offset, offset + size),
            title: title.slice(0, -4), ext: title.slice(-3).toLowerCase(),
          });
        });
        pending.current = undefined;
        if (!ok) break;
        if (last) count++;
      }
    }
    running.current = false;
    setBusy(false);
    setStatus('Added or matched ' + count + '/' + files.length);
  };

  const choose = (folder: boolean) => {
    const input = document.createElement('input');
    input.type = 'file';
    input.multiple = true;
    input.accept = '.mp3,.ogg,.wav';
    if (folder) input.setAttribute('webkitdirectory', '');
    input.onchange = () => upload(Array.from(input.files || []));
    input.click();
  };

  return (
    <div>
      <Button disabled={busy} icon="upload" onClick={() => choose(false)}>Add tracks</Button>
      <Button disabled={busy} icon="folder" onClick={() => choose(true)}>Add folder</Button>
      {busy && <Button onClick={() => {
        running.current = false;
        pending.current?.done(false);
      }}>Cancel</Button>}
      {' To selected scene · MP3 / OGG / WAV · 12 MiB each · ' + status}
    </div>
  );
}
