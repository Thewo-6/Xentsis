# Xentsis

A native iOS application that analyzes the sentiment of tweets and social media posts from X (Twitter). Simply enter a search term, and Xentsis will fetch recent tweets and display the overall sentiment using intuitive emoji feedback.

## Features

- 🔍 **Real-time Tweet Search**: Search for tweets using any keyword or phrase
- 🧠 **ML-Powered Sentiment Analysis**: Uses Apple's Core ML with a pre-trained sentiment classifier model
- 😊 **Visual Sentiment Indicators**: Displays sentiment as an emoji ranging from very positive (😍) to very negative (😡)
- 🌍 **English Language Filter**: Automatically filters tweets to English-language posts only
- ⚡ **Fast & Responsive**: Async/await for smooth UI performance while fetching and analyzing data
- 🔐 **Secure API Handling**: Credentials stored securely in Secrets.plist

## Sentiment Scale

The app rates sentiment on a scale with the following emoji representations:

| Sentiment Score | Emoji | Meaning |
|---|---|---|
| ≥ 30 | 😍 | Very Positive |
| 20-29 | 😊 | Positive |
| 10-19 | 😀 | Somewhat Positive |
| 0 | 😐 | Neutral |
| -1 to -9 | 😕 | Somewhat Negative |
| -10 to -19 | ☹️ | Negative |
| -20 to -99 | 😠 | Very Negative |
| ≤ -100 | 😡 | Extremely Negative |

## Requirements

- iOS 13.0 or later
- Xcode 12.0 or later
- X API v2 credentials (Bearer Token, API Key, API Secret)
- Active internet connection

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/Xentsis.git
cd Xentsis
```

### 2. Set Up X API Credentials

This app requires X (Twitter) API v2 credentials. Follow these steps:

1. Go to [X Developer Portal](https://developer.twitter.com/)
2. Create a project and get your API credentials:
   - API Key (Consumer Key)
   - API Secret (Consumer Secret)
   - Bearer Token

3. Create a `Secrets.plist` file in the Xentsis project (if it doesn't exist):
   - Open Xcode
   - Right-click on the Xentsis folder in the project navigator
   - Select "New File"
   - Choose "Property List"
   - Name it `Secrets.plist`

4. Add your credentials to `Secrets.plist`:
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
   <plist version="1.0">
   <dict>
       <key>API Key</key>
       <string>YOUR_API_KEY_HERE</string>
       <key>API Secret</key>
       <string>YOUR_API_SECRET_HERE</string>
       <key>Bearer Token</key>
       <string>YOUR_BEARER_TOKEN_HERE</string>
   </dict>
   </plist>
   ```

5. **Important**: Add `Secrets.plist` to `.gitignore` to prevent committing sensitive credentials:
   ```bash
   echo "Secrets.plist" >> .gitignore
   ```

### 3. Open in Xcode

```bash
open Xentsis.xcodeproj
```

### 4. Build and Run

- Select a simulator or connected device
- Press `Cmd + R` to build and run

## Usage

1. **Launch the App**: Open Xentsis on your device or simulator
2. **Enter a Search Term**: Type a keyword or phrase in the text field (e.g., "Apple", "iOS development", "machine learning")
3. **Search**: Tap "Predict" or press Enter
4. **View Results**: The app displays an emoji representing the overall sentiment of the tweets found
5. **Interpret**: Check the sentiment scale above to understand what the emoji means

### Example Searches
- "machine learning" - See if people are excited about ML
- "coffee" - Check sentiment around your favorite beverage
- "iOS development" - Gauge developer sentiment for Apple's platform
- "climate change" - Analyze public opinion on global topics

## Architecture

### Components

- **ViewController**: Main UI controller handling user input and sentiment display
- **XAPIManager**: Manages communication with the X API v2, handles authentication and tweet fetching
- **SentimentClassifier**: Core ML model for sentiment classification (Positive/Negative/Neutral)
- **Models**: Data structures for tweets and API responses

### How It Works

1. User enters a search term
2. XAPIManager sends a request to X API v2 (with language filter for English)
3. API returns up to 100 recent tweets matching the query
4. SentimentClassifier (Core ML model) analyzes each tweet
5. App aggregates sentiment scores:
   - Positive tweets: +1
   - Negative tweets: -1
   - Neutral tweets: 0
6. Total score determines the emoji displayed

## Technical Stack

- **Language**: Swift
- **UI Framework**: UIKit with Storyboard
- **Networking**: URLSession with async/await
- **Machine Learning**: Core ML with Vision framework
- **API**: X (Twitter) API v2
- **Storage**: Property List (.plist) for configuration

## Troubleshooting

### "Failed to load Secrets.plist"
- Ensure `Secrets.plist` exists in the project
- Verify the file is included in the app target (Build Phases → Copy Bundle Resources)

### API Errors
- Check that your X API credentials are correct
- Verify your API tier has access to the `/tweets/search/recent` endpoint
- Ensure you have sufficient API quota remaining

### No Results
- Try a broader search term
- Verify internet connection is active
- Check that the search term returns English tweets

## Contributing

Contributions are welcome! Feel free to open issues or submit pull requests for:
- Bug fixes
- New features
- Performance improvements
- Documentation improvements

## License

This project is open source and available under the MIT License. See `LICENSE` file for details.

## Author

Created by Max Ally Wolf THERESIAS

---

**Note**: This application requires valid X API v2 credentials to function. Ensure you have API access before running the app.
