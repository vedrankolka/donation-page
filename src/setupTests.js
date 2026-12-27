import '@testing-library/jest-dom';
import { TextEncoder, TextDecoder } from 'util';

// react-router v7 uses TextEncoder, which CRA's jsdom (Jest 27) does not provide.
Object.assign(global, { TextEncoder, TextDecoder });
