import { Route } from '@angular/router';

export const appRoutes: Route[] = [
    { path: '', redirectTo: '/login', pathMatch: 'full' },
    { path: '', loadChildren: () => import('../features/authentication/authentication.routes').then(r => r.AUTHENTICATION_ROUTES) }
];
