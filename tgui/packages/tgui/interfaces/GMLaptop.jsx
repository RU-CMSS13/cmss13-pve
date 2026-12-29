import { useState } from 'react';

import { useBackend } from '../backend';
import { Box, Button, Input, NoticeBox, ProgressBar, Section, TextArea } from '../components';
import { Window } from '../layouts';

export const GMLaptop = () => {
  const { data, act } = useBackend();
  const [document, setDocument] = useState(null);
  const editing = document && data.admin && !data.transfer;
  return (
    <Window width={550} height={500} theme="ntos">
      <Window.Content scrollable>
        <Section
          title={editing ? 'Настройка ноутбука' : data.title}
          buttons={data.admin && (
            editing ? (
              <>
                <Button icon="save" onClick={() => {
                  act('edit', document);
                  setDocument(null);
                }}>
                  Сохранить
                </Button>
                <Button onClick={() => setDocument(null)}>Отмена</Button>
              </>
            ) : (
              <Button icon="pen" disabled={!!data.transfer} onClick={() => {
                setDocument({ title: data.title, body: data.body });
              }}>
                Настроить
              </Button>
            )
          )}
        >
          {editing ? (
            <>
              <Box mb={0.5}>Заголовок</Box>
              <Input fluid value={document.title} maxLength={data.text_limit}
                onInput={(_, title) => setDocument((draft) => ({ ...draft, title }))}
              />
              <Box mt={1} mb={0.5}>Информация</Box>
              <TextArea fluid scrollbar height="14em" value={document.body}
                maxLength={data.text_limit}
                onInput={(_, body) => setDocument((draft) => ({ ...draft, body }))}
              />
              <Box color="label" mt={0.5}>{document.body.length} / {data.text_limit}</Box>
            </>
          ) : (
            <Box style={{ whiteSpace: 'pre-wrap', overflowWrap: 'anywhere' }}>{data.body}</Box>
          )}
        </Section>
        {!!data.data_terminal && (
          <Section title="Перенос данных">
            <NoticeBox info>
              Каждая операция занимает 10 минут. Готовый диск появится рядом с ноутбуком.
            </NoticeBox>
            {data.transfer ? (
              <>
                <Box>
                  {data.transfer === 'download' ? 'Скачивание на накопитель' : 'Загрузка с накопителя'}
                </Box>
                <ProgressBar value={data.progress / 100} color="blue">
                  {data.progress}%
                </ProgressBar>
              </>
            ) : (
              <>
                <Button icon="download" disabled={!data.has_files || data.disk} onClick={() => act('download')}>
                  Скачать на накопитель
                </Button>
                <Button icon="upload" disabled={!data.disk_data} onClick={() => act('upload')}>
                  Загрузить с накопителя
                </Button>
                <Button disabled={!data.disk} onClick={() => act('eject')}>
                  Извлечь накопитель
                </Button>
                <Box color="label" mt={1}>
                  {data.disk ? 'Накопитель вставлен.' : 'Для загрузки вставьте диск с данными в ноутбук.'}
                </Box>
              </>
            )}
          </Section>
        )}
      </Window.Content>
    </Window>
  );
};
