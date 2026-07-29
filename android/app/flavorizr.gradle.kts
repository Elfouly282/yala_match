import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("app")

    productFlavors {
        create("admin") {
            dimension = "app"
            applicationId = "app.yalamatch.yala_match.admin"
            resValue(type = "string", name = "app_name", value = "Yala Match Admin")
        }
        create("user") {
            dimension = "app"
            applicationId = "app.yalamatch.yala_match.user"
            resValue(type = "string", name = "app_name", value = "Yala Match")
        }
    }

    buildFeatures.resValues = true
}