import '../styles/interfaces/DimaBotOrders.scss';

import { useEffect } from 'react';

import { useBackend } from '../backend';
import { Box, Button, Stack } from '../components';
import { Window } from '../layouts';

export const DimaBotOrders = () => {
  const { act, data } = useBackend();
  useEffect(() => {
    const closeOnY = (event) => {
      if (event.code === 'KeyY') { event.preventDefault(); act('close'); }
    };
    window.addEventListener('keydown', closeOnY);
    return () => window.removeEventListener('keydown', closeOnY);
  }, []);
  const icons = { follow: 'angle-double-right', hold: 'map-marker-alt', guard: 'shield-alt', demolish: 'bomb', heal: 'briefcase-medical', build: 'hammer', repair: 'wrench' };
  return (
    <Window width={290} height={540} theme="hackerman">
      <Window.Content scrollable className="DimaSquad">
        <Box className="DimaSquad__header">USCM // СОСТАВ ОТРЯДА</Box>
        <Stack vertical>
          {(data.roster || []).map((member) => (
            <Stack.Item key={member.id}>
              <Button fluid selected={member.selected} className="DimaSquad__member" onClick={() => act('select', { id: member.id })}>
                <Box bold>{member.name}</Box>
                <Box fontSize="11px" opacity={0.7}>{member.role}{!member.available && ' · вне связи'}</Box>
              </Button>
            </Stack.Item>
          ))}
        </Stack>
        <Button fluid transparent mt={1} onClick={() => act('clear')}>Снять выбор — командовать отрядом</Button>
        <Box className="DimaSquad__header" mt={1}>{data.bot_name}</Box>
        <Stack vertical>
          {(data.commands || []).map((command) => (
            <Stack.Item key={command.id}>
              <Button fluid icon={icons[command.id] || 'chevron-right'} onClick={() => act('order', { order: command.id })}>{command.label}</Button>
            </Stack.Item>
          ))}
        </Stack>
        <Button fluid mt={1} icon="times" onClick={() => act('close')}>Закрыть · Y</Button>
      </Window.Content>
    </Window>
  );
};
