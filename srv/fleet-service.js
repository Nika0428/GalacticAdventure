const cds = require('@sap/cds');
const { v4: uuidv4 } = require('uuid');

let nodemailer;
try { nodemailer = require('nodemailer'); } catch(e){ nodemailer = null; }

module.exports = cds.service.impl(function() {
  const LOG = cds.log('fleet-service');

  this.before('CREATE', 'Spacefarers', async (req) => {
    const data = req.data;

    if (data.name) data.name = String(data.name).trim();

    if (data.stardustCollection == null || isNaN(data.stardustCollection)) {
      data.stardustCollection = 0;
    }
    data.stardustCollection = Math.max(0, Math.round(Number(data.stardustCollection)));

    const BONUS_THRESHOLD = 50;
    const BONUS_AMOUNT = 100;
    if (data.stardustCollection < BONUS_THRESHOLD) {
      LOG.info(`Enhancing stardustCollection from ${data.stardustCollection} by ${BONUS_AMOUNT}`);
      data.stardustCollection += BONUS_AMOUNT;
    }

    if (data.wormholeNavigationSkill == null || isNaN(data.wormholeNavigationSkill)) {
      data.wormholeNavigationSkill = 10;
    }
    data.wormholeNavigationSkill = Math.max(0, Math.min(100, Math.round(Number(data.wormholeNavigationSkill))));

    if (!data.department) {

    }
  });

  this.after('CREATE', 'Spacefarers', async (req) => {
    const sf = req.data;
    const emailTo = sf.createdBy || sf.name || 'spacefarer@local';

    const subject = `Welcome aboard, ${sf.name || 'Spacefarer'}!`;
    const body = `Congratulations ${sf.name || ''}!\n\nYou have embarked on your Galactic Adventure.\n\nStardust: ${sf.stardustCollection}\nWormhole Skill: ${sf.wormholeNavigationSkill}\n\nMay the cosmic winds be with you!`;

    if (nodemailer && process.env.SMTP_HOST) {
      try {
        const transporter = nodemailer.createTransport({
          host: process.env.SMTP_HOST,
          port: process.env.SMTP_PORT || 587,
          secure: !!process.env.SMTP_SECURE, 
          auth: {
            user: process.env.SMTP_USER,
            pass: process.env.SMTP_PASS
          }
        });
        await transporter.sendMail({
          from: process.env.EMAIL_FROM || 'noreply@spacefleet.local',
          to: emailTo,
          subject,
          text: body
        });
        LOG.info(`Notification email sent to ${emailTo}`);
      } catch (e) {
        LOG.warn('Email send failed, fallback to console', e.message);
        LOG.info('Email body:\n' + body);
      }
    } else {
      LOG.info(`(Simulated Email) To: ${emailTo}\nSubject: ${subject}\n\n${body}`);
    }
  });

  this.on('embarkOnAdventure', async (req) => {
    const id = req.data.spacefarerId;
    if (!id) req.reject(400, 'spacefarerId is required');
    return `Embark started for ${id}`;
  });

});
