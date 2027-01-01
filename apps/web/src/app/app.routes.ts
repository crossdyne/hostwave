import { Route } from '@angular/router';

export const appRoutes: Route[] = [
    { path: '', redirectTo: '/login', pathMatch: 'full' },
    { path: '', loadChildren: () => import('../features/authentication/authentication.routes').then(r => r.AUTHENTICATION_ROUTES) },
    { path: 'access-denied', loadComponent: () => import('../shared/pages/access-denied/access-denied-page.component').then(c => c.AccessDeniedPageComponent) },
    { path: '**', loadComponent: () => import('../shared/pages/not-found/not-found-page.component').then(c => c.NotFoundPageComponent) }
];
