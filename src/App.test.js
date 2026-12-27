import { render, screen } from '@testing-library/react';
import { MemoryRouter, Routes, Route } from 'react-router';
import Donation from './Donate';

test('renders donation page', () => {
  render(
    <MemoryRouter>
      <Routes>
        <Route path="/" element={<Donation />} />
      </Routes>
    </MemoryRouter>
  );
  expect(screen.getByText('Donation')).toBeInTheDocument();
});
