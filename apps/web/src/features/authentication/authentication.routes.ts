import { Routes } from "@angular/router";

export const AUTHENTICATION_ROUTES: Routes = [
    {
        path: '',
        loadComponent: () => import('../../layouts/authentication/authentication-layout').then(c => c.AuthenticationLayoutComponent),
        children: [
            { path: 'login', loadComponent: () => import('./pages/login/login-page.component').then(c => c.LoginPageComponent) },
            { path: 'register', loadComponent: () => import('./pages/register/register-page.component').then(c => c.RegisterPageComponent) }
        ]
    }
];