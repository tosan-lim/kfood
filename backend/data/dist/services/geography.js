"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.locationOptions = exports.inferredState = exports.geographicCoordinates = exports.findCity = exports.findState = exports.findCountry = exports.locationKey = void 0;
const country_state_city_1 = require("country-state-city");
const locationKey = (value) => String(value || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').trim().toLowerCase().replace(/\s+/g, ' ');
exports.locationKey = locationKey;
const aliases = { korea: 'KR', 'south korea': 'KR', usa: 'US', uk: 'GB', uae: 'AE', 'united states of america': 'US' };
const findCountry = (name) => {
    const key = (0, exports.locationKey)(name);
    return country_state_city_1.Country.getCountryByCode(aliases[key] || String(name || '').toUpperCase()) || country_state_city_1.Country.getAllCountries().find(country => (0, exports.locationKey)(country.name) === key);
};
exports.findCountry = findCountry;
const findState = (country, state) => {
    const match = (0, exports.findCountry)(country);
    return match ? country_state_city_1.State.getStatesOfCountry(match.isoCode).find(item => (0, exports.locationKey)(item.name) === (0, exports.locationKey)(state) || item.isoCode.toLowerCase() === (0, exports.locationKey)(state)) : undefined;
};
exports.findState = findState;
const cityCache = new Map();
const resolvedCities = new Map();
const findCity = (country, state, city) => {
    const match = (0, exports.findCountry)(country);
    if (!match || !city)
        return undefined;
    const region = (0, exports.findState)(country, state);
    if (state && !region)
        return undefined;
    const lookupKey = `${match.isoCode}|${region?.isoCode || ''}|${(0, exports.locationKey)(city)}`;
    if (resolvedCities.has(lookupKey))
        return resolvedCities.get(lookupKey);
    let cities = cityCache.get(match.isoCode);
    if (!cities) {
        cities = country_state_city_1.City.getCitiesOfCountry(match.isoCode) || [];
        cityCache.set(match.isoCode, cities);
    }
    const aliases = { bangalore: 'bengaluru', gurgaon: 'gurugram' };
    const name = aliases[(0, exports.locationKey)(city)] || (0, exports.locationKey)(city);
    const matches = cities.filter(item => ((0, exports.locationKey)(item.name) === name || (0, exports.locationKey)(item.name) === (0, exports.locationKey)(city)) && (!region || item.stateCode === region.isoCode));
    // A repeated city name without a state is ambiguous; never guess a pin.
    const result = matches.length === 1 ? matches[0] : undefined;
    resolvedCities.set(lookupKey, result);
    return result;
};
exports.findCity = findCity;
const geographicCoordinates = (country, state, city, level) => {
    const entry = level === 'city' ? (0, exports.findCity)(country, state, city) : level === 'state' ? (0, exports.findState)(country, state) : (0, exports.findCountry)(country);
    if (!entry?.latitude || !entry.longitude)
        return undefined;
    const latitude = Number(entry.latitude), longitude = Number(entry.longitude);
    return Number.isFinite(latitude) && Number.isFinite(longitude) ? [latitude, longitude] : undefined;
};
exports.geographicCoordinates = geographicCoordinates;
const inferredState = (country, city) => {
    const match = (0, exports.findCity)(country, null, city);
    return match ? country_state_city_1.State.getStateByCodeAndCountry(match.stateCode, match.countryCode)?.name || null : null;
};
exports.inferredState = inferredState;
const locationOptions = (country, state) => {
    if (!country)
        return country_state_city_1.Country.getAllCountries().map(item => ({ name: item.name, code: item.isoCode }));
    const match = (0, exports.findCountry)(country);
    if (!match)
        return [];
    if (!state)
        return country_state_city_1.State.getStatesOfCountry(match.isoCode).map(item => ({ name: item.name, code: item.isoCode }));
    const region = (0, exports.findState)(country, state);
    return region ? country_state_city_1.City.getCitiesOfState(match.isoCode, region.isoCode).map(item => ({ name: item.name, code: item.name })) : [];
};
exports.locationOptions = locationOptions;
