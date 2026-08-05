import { HttpClient } from '@angular/common/http';
import { inject } from '@angular/core';
import { environment } from '../../../environment';

export abstract class ServiceBase {
  protected readonly http = inject(HttpClient);
  private readonly apiUrl = environment.backendUrl;

  protected get<T>(endpoint: string) {
    return this.http.get<T>(this.buildUrl(endpoint));
  }

  protected post<T>(endpoint: string, body: unknown) {
    return this.http.post<T>(this.buildUrl(endpoint), body);
  }

  protected put<T>(endpoint: string, body: unknown) {
    return this.http.put<T>(this.buildUrl(endpoint), body);
  }

  protected patch<T>(endpoint: string, body: unknown) {
    return this.http.patch<T>(this.buildUrl(endpoint), body);
  }

  protected delete<T>(endpoint: string) {
    return this.http.delete<T>(this.buildUrl(endpoint));
  }

  protected postFormData<T>(endpoint: string, formData: FormData) {
    return this.http.post<T>(this.buildUrl(endpoint), formData);
  }

  protected getBlob(endpoint: string) {
    return this.http.get(this.buildUrl(endpoint), { responseType: 'blob' });
  }

  private buildUrl(endpoint: string): string {
    const cleanApiUrl = this.apiUrl.replace(/\/$/, '');
    const cleanEndpoint = endpoint.replace(/^\//, '');

    return `${cleanApiUrl}/${cleanEndpoint}`;
  }
}