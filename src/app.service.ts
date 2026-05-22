import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getHello(): string {
    return 'Hello World! and Hello Deepak kumar How are you bro';
  }
}
