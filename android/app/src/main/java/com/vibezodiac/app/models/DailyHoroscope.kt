package com.vibezodiac.app.models

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

@Serializable
data class DailyHoroscope(
    val id: String,
    @SerialName("zodiac_sign_id") val zodiacSignId: String,
    @SerialName("horoscope_date") val horoscopeDate: String,
    @SerialName("todays_focus") val todaysFocus: String,
    @SerialName("love_forecast") val loveForecast: String,
    @SerialName("career_forecast") val careerForecast: String,
    @SerialName("finance_forecast") val financeForecast: String,
    @SerialName("health_forecast") val healthForecast: String,
    @SerialName("lucky_number") val luckyNumber: Int,
    @SerialName("lucky_color") val luckyColor: String,
    @SerialName("lucky_time") val luckyTime: String,
    @SerialName("overall_rating") val overallRating: Int
)
