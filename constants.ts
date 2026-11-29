import { Announcement, Homework, Lesson, User, Grade } from './types';

// All data is now fetched from Firebase. 
// These arrays remain empty to ensure no mock data is accidentally used.

export const MOCK_USER_STUDENT: User = {
  uid: '',
  id: '',
  name: '',
  email: '',
  role: 'student',
  className: ''
};

export const MOCK_USER_TEACHER: User = {
  uid: '',
  id: '',
  name: '',
  email: '',
  role: 'teacher'
};

export const SCHEDULE: Lesson[] = [];
export const ANNOUNCEMENTS: Announcement[] = [];
export const HOMEWORKS: Homework[] = [];
export const MOCK_GRADES: Grade[] = [];

/** Classes (groups) of the madrasa.
 *  Set to true to bring back the «Сёстры / Братья» choice at registration. */
export const ENABLE_GROUPS = false;

export const GROUPS = [
  { id: 'sisters', label: 'Сёстры' },
  { id: 'brothers', label: 'Братья' },
] as const;
export type GroupId = (typeof GROUPS)[number]['id'];
export const groupLabel = (id?: string | null) => GROUPS.find(g => g.id === id)?.label || '';
