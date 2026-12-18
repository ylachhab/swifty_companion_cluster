# Swifty Companion

A Flutter client for looking up 42 Network profiles. The search screen
looks up a login and opens a profile built from the API response.

## Data flow

The app loads its configuration through `flutter_dotenv` and starts on the
search screen. The API service handles OAuth access and HTTP requests.
The profile screen displays fields from the Dart user model. The project
uses Flutter secure storage for cached authorization data.

## Run locally

Install Flutter with a Dart version matching [pubspec.yaml](pubspec.yaml)
and use an emulator or device you control. Copy the existing template
file, including its current spelling, if there is no local `.env`:

```sh
cp -n .env.exemple .env
flutter pub get
flutter devices
flutter run -d <device-id>
```

Fill in the local configuration using an authorized test integration
before starting Flutter. Because this checkout loads configuration as a
Flutter asset, use it only in a controlled development build. Keep
credentials out of Git and out of any distributed binary.

To try the lookup, enter the login of an account you have permission to
use for testing. Check the result screen, then try a test login that
does not exist to exercise the empty or error state.
