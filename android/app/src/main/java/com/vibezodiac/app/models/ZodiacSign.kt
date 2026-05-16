package com.vibezodiac.app.models

data class ZodiacSign(
    val id: String,
    val name: String,
    val emoji: String,
    val dateRange: String,
    val element: String,
    val rulingPlanet: String,
    val description: String
)

// Helper function to get all zodiac signs
fun getAllZodiacSigns(): List<ZodiacSign> {
    return listOf(
        ZodiacSign(
            id = "aries",
            name = "Aries",
            emoji = "♈",
            dateRange = "Mar 21 - Apr 19",
            element = "Fire",
            rulingPlanet = "Mars",
            description = "The Ram - Bold, ambitious, and confident"
        ),
        ZodiacSign(
            id = "taurus",
            name = "Taurus",
            emoji = "♉",
            dateRange = "Apr 20 - May 20",
            element = "Earth",
            rulingPlanet = "Venus",
            description = "The Bull - Reliable, patient, and practical"
        ),
        ZodiacSign(
            id = "gemini",
            name = "Gemini",
            emoji = "♊",
            dateRange = "May 21 - Jun 20",
            element = "Air",
            rulingPlanet = "Mercury",
            description = "The Twins - Adaptable, curious, and social"
        ),
        ZodiacSign(
            id = "cancer",
            name = "Cancer",
            emoji = "♋",
            dateRange = "Jun 21 - Jul 22",
            element = "Water",
            rulingPlanet = "Moon",
            description = "The Crab - Intuitive, emotional, and protective"
        ),
        ZodiacSign(
            id = "leo",
            name = "Leo",
            emoji = "♌",
            dateRange = "Jul 23 - Aug 22",
            element = "Fire",
            rulingPlanet = "Sun",
            description = "The Lion - Confident, generous, and charismatic"
        ),
        ZodiacSign(
            id = "virgo",
            name = "Virgo",
            emoji = "♍",
            dateRange = "Aug 23 - Sep 22",
            element = "Earth",
            rulingPlanet = "Mercury",
            description = "The Virgin - Analytical, practical, and meticulous"
        ),
        ZodiacSign(
            id = "libra",
            name = "Libra",
            emoji = "♎",
            dateRange = "Sep 23 - Oct 22",
            element = "Air",
            rulingPlanet = "Venus",
            description = "The Scales - Diplomatic, fair, and social"
        ),
        ZodiacSign(
            id = "scorpio",
            name = "Scorpio",
            emoji = "♏",
            dateRange = "Oct 23 - Nov 21",
            element = "Water",
            rulingPlanet = "Pluto",
            description = "The Scorpion - Passionate, resourceful, and brave"
        ),
        ZodiacSign(
            id = "sagittarius",
            name = "Sagittarius",
            emoji = "♐",
            dateRange = "Nov 22 - Dec 21",
            element = "Fire",
            rulingPlanet = "Jupiter",
            description = "The Archer - Optimistic, freedom-loving, and philosophical"
        ),
        ZodiacSign(
            id = "capricorn",
            name = "Capricorn",
            emoji = "♑",
            dateRange = "Dec 22 - Jan 19",
            element = "Earth",
            rulingPlanet = "Saturn",
            description = "The Goat - Disciplined, responsible, and ambitious"
        ),
        ZodiacSign(
            id = "aquarius",
            name = "Aquarius",
            emoji = "♒",
            dateRange = "Jan 20 - Feb 18",
            element = "Air",
            rulingPlanet = "Uranus",
            description = "The Water Bearer - Independent, humanitarian, and original"
        ),
        ZodiacSign(
            id = "pisces",
            name = "Pisces",
            emoji = "♓",
            dateRange = "Feb 19 - Mar 20",
            element = "Water",
            rulingPlanet = "Neptune",
            description = "The Fish - Compassionate, artistic, and intuitive"
        )
    )
}
