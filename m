Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.140
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796786282;
	b=rbjMEc2O67f24K2D9ZSzAgu/T3CBdLCeH3+b2ZafMmmQSfgaFhRsBeOuIVTZwgh2xkOu
	 7LoEFAlpTKMx/H/az2eaMka4MTwVMfcw9haTBpp1s1i26dkardPt8xltVveHByZ1amvy6
	 QyRMmR2/fy3D9RQr7aFbspkGzinBm911qRFpLrZWFRXddqOWPZI30RQYRi/LpEXF90wZs
	 kd6s67I4+geyEp6JthX/IguhdmmTFR+gtt8n0QxqebgRyq/4Wjb+XwKpq7oXKkYaf7tVr
	 eAB6bv/krc6Dw+PRfVlXHSjK6onQQfn4qYDQZK8Zta+i61Vax6jmIztfwJPBpdRW1Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786282;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IRKOJbu1ujz4ZXg9EhcpOOTFj4zA8cOzzqUxnVNx5p8=;
	b=uLuxkH08Nx3cwLq4+bMvHMT5M0e1ZALc3qVoKvO8QLtp/YgEgYPMCxaehe2VFtNFT1zx
	 yJK4U4P+Nydez1plKasM9eukVfZn5SVl/N4c+nNXqkc2R1w2R/qxnNsSygCIjzZbkES4i
	 syTQiX96v7lYBk2Wwo7VGXM0YSCtu8hx7nPgY1ZN/snb58xGwmb/bWsFS8meAC7x1FOLB
	 3WoImhOc4LdZqEXYXTNs8I5mV9uPEc++BtltwcwL560nsD+dBuLlQqLecIwN8MrJZQP4A
	 QlQdjwhHu5qykEQ1blxPf5S+R0wTtA9w3Egiu8/0qLPddpeSRCDccX06v/ZfxsQtByg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=go8y19Bz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.140
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021140.outbound.protection.outlook.com [52.101.125.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C5B606A320
	for <ntb@lists.linux.dev>; Wed,  9 Dec 2026 03:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=go8y19Bz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z+xA3W0WaP/P2TS1vsC0MzsnkCVhyblQMoq/xJyLMIIpPm2Wg0oHZCpxgfkiRX98ACVm7/Di2OJUZu1cV6bIrESpYOh392bA7GjKl8RmYgBOoyPsMIGo7WrpUr2qleAt5luo9WyiNRP/O0WwL258yTe0sQwBL4zMKe2MgG/2Z2BodghXjidpFfhpeq5OB2gfdfGwWdLkKQUY0HYRmKqfOjXM1S9Y2GYDWWWnZaopV7JkmrQWh8dPi6ySeMKDHzcPuyAOLkdCliHDgC6TqJKrNGCiGKiZ9nZ0i5QoQY+e6n6fslazMHuFPlI3o67lB6CyOanAu3iQ0ZxCoSY+OcpWUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IRKOJbu1ujz4ZXg9EhcpOOTFj4zA8cOzzqUxnVNx5p8=;
 b=sw24kFXbZNQVmbleYRdb5KDPHVGCaDb1ipNc87dj5dTE54Hk9G3VC3QeCSzL9V6Eh9KJ7WtcdnS57PyAi632LoJjY3pKpn6Ds1G/DZTH2CnurjyQrWWCuk340mlIvAAwVD/3TEwXUIetzogCRY4dwQcWGW0AA3YDEIhnxeAHARAQ9+lVaM3LTUZ8xjMRGM8u7v+Qm0X4777Z4fRQqJhBSBi0uoIULxgpApDhRBsxRMsMkBNMriVzusEPScV5/E1jdU3gKXbNKsmYhuqjy0yJthz9Cbcim6ut77M5fKt80cep5C35GTArGHQly7oz28+wNtxhmyAk0Hrl9fWrhBkYiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IRKOJbu1ujz4ZXg9EhcpOOTFj4zA8cOzzqUxnVNx5p8=;
 b=go8y19BzG46Osu41/87slO+p9D8uVHXAKpmlOGSa6u0qO3TnfDQPXzN6kGVM2uAc1LHlvZlXigiGau8HWXNmAibT+XTgDjySikRRutz+0EGgEO1VULCR9WoTzYhSzBKKs6RBAaIo7DV2p5HNMeL2Mtw/Llj4Cjq5f8Ty9vlIg3A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from OS7P286MB6859.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:42c::16)
 by TY7P286MB5887.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:2aa::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 03:17:57 +0000
Received: from OS7P286MB6859.JPNP286.PROD.OUTLOOK.COM
 ([fe80::68ab:417:9dec:6c25]) by OS7P286MB6859.JPNP286.PROD.OUTLOOK.COM
 ([fe80::68ab:417:9dec:6c25%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 03:17:56 +0000
Date: Wed, 9 Dec 2026 12:17:55 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>, 
	Jon Mason <jdmason@kudzu.us>, Allen Hubbe <allenbh@gmail.com>, 
	Logan Gunthorpe <logang@deltatee.com>, Frank Li <Frank.Li@kernel.org>, ntb@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late
 link cleanup
Message-ID: <aximxIOHIYGYMAWw@z790sl>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
 <axa_BkalxhmrR1nb@z790sl>
 <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com>
X-ClientProxiedBy: TYCP286CA0279.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c9::6) To OS7P286MB6859.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:42c::16)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS7P286MB6859:EE_|TY7P286MB5887:EE_
X-MS-Office365-Filtering-Correlation-Id: b6c07b5b-d9d9-4b02-592b-08df55a30543
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|4143699003|5023799004|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	wVagQyODF+Fhx/nYYkkdc8zdwkOBHr0ROBgdzM+8Or/FL0eqEz2XhUtQPwYGE93ClV3oMOc+kFW+4Bdolm/g6opjMQZlV/DsJZCI2AnALl/wYYfHPwNdIrqyvOj96jBaL80PPQ1ig4q5l4YZhf5JeaSpq4DHGf0s8niOzs9U90ROf89d+fL50IFzTeU1I+nbygswxTSA0zVZRkIu9EWMxLmoZNv2JEnlmvvg+iLtUZRXgUsC4+cLSFJ16LfcYzjYIu5h1UkTIgEXm8Q+qLREfED33amTR9M0wvgRyOW5PD8TtO/JLWnq28zV4W9JKIc+j7AUC6hh6+wzJmF5s5rlYkZOp9spCCe9+ESLV3GW/G2veHJLXcvsDpAmvxgET81ylRP6HrwCqvHEhkJheS2Dt6u2ukcv8Oq7fZ+Bt9+/gyO4gQffi/UtXlPxfWl49gRYvs5pqozcPrcDk0pdxXyIrsNEdoihsfOS99RouX3beipo4IeBJVClwQKENWGOmjGvqiKAV8EGYXWUcNvXWhPDcaf6QIeGMpJ/XgwJNQSZMLm91yskkmPUQKng/m85MMNhFzhPPR/PQfII9inGvINgG+xqu1BtIFCDxeUYUj1IeAo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS7P286MB6859.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hsvwU3MGsGojxJkKoanKneQB/SuyIUFAjQuIIoiO+Aw8iw7t9f1Dq7CtiA/6?=
 =?us-ascii?Q?vp+13oPs9ATI9+e4kHSsg3K6rfC2dp2C0mriVAqkebgLqvE9gd1Y9bHYG+cg?=
 =?us-ascii?Q?ZefaOTD+CSFZsG9BfXJ1zXgDKgTTfgIVV+6CLPTHbqndihcTZ22rf8vpV0Cz?=
 =?us-ascii?Q?MhxmO7KuT+5EJx9x/A94uEWWwEn68Bu4AH1F4epPhd3b3BFaStoUv+EZggR7?=
 =?us-ascii?Q?aMJL/0YPTAyLTiU2W0n9uZ02HkLDsojTf7S4L65+CSQxuBFxn0RDxmOY0XZW?=
 =?us-ascii?Q?FIsTE095HXAVpQsuPS6izPmXayI100gC/RTiN0efsDkEayjePGUQQ1hEZIK+?=
 =?us-ascii?Q?TcbdKzyJ3goQDGXIs7rhUsfRZtUBIZPt5rtzWC5j/bveThPnKtX0WT/yzmvx?=
 =?us-ascii?Q?n32E4Gh1x9xI5AF30IVbp9Kejd21/V6IlrSouMqQykdvfHGZk6HMrNoRY2KJ?=
 =?us-ascii?Q?dF4YSNVgdmos2FzNyf+goWqDnNoOIIDjWf+fu3AmIcwvYrQNJ5u77prfg82h?=
 =?us-ascii?Q?6cKuKAXZcxchC/2Oy4B9YZcmXD58L0z+/orXPP1O1gudwcXrxMGXEmfJmhE/?=
 =?us-ascii?Q?HtqQLqj53XVUxmPnoAbagOdmpn9XyZs1Xmq2kpl8QoPvx0ZhUFOO8ixHzyu5?=
 =?us-ascii?Q?q6SvB7ep4Og8xHKp7DzNA2V+nZ/26VbSSWILZhpTbycR+TIHckW7ZDJM8KxG?=
 =?us-ascii?Q?/v7MUhvvjD3qnM1q4La4BcMVUoKKveSV3DNqCHMKLkEEqTP3UST3Z57lU09Z?=
 =?us-ascii?Q?sz14TXUel8FV/g6gknJslVtGVbrjhRtHnUbtf2mPCQiYNq/MlwHGZWh1dh1Q?=
 =?us-ascii?Q?313XujJINZj4l5ZtShe16hdq6Kel2rqy59ovOd2odcRH77pb/fTpBsKt5Zqv?=
 =?us-ascii?Q?snr1ogrYkZFJXji2UMkZt7miaTBUC2dD+XLVcZNunE1Qz7NioCrKfPQq9FY+?=
 =?us-ascii?Q?AgAxk+IFQuoMlqyYjEB2bDJNfBK7hdizuCSVBFLG5+qAW0A4Qcss13zN9bUD?=
 =?us-ascii?Q?xD2aFxeULa7MuCbJJkQQ6tvtCwMEXxNwE7OtRc1J1Pz4nK4rUjU+JHabFfuG?=
 =?us-ascii?Q?4oRE77XGlelwfP7T+dZN/ATgLb8F4A6OHSwLNc93bu+uOxQPqdeYeFSXiupR?=
 =?us-ascii?Q?F8I7L66fXdt962HAupeC52FAK0gugeghGA/wE8oYc3+koz41dze+zwd09Zwd?=
 =?us-ascii?Q?5GbGDOJU50uH5OIiAxw4QVGOjKE6w64RusWEMMhY/9cGY6k77LE/znhsb6Sc?=
 =?us-ascii?Q?KK9PQ0xTlYblSblBh26lHzm2yPQtX9AFWYEyk8rnZlLG2fIfNvSqUQJM8/3+?=
 =?us-ascii?Q?jrliTR+6gBCAvmYQYPBAdqTkG4pVc/rVzx63dyti1VC7kQw4rilxtS9GEseM?=
 =?us-ascii?Q?2G8mBVc2jWQ3jTjlcTheB6Uw02Q8GfQWJOuThPFt/YymLpMXR1Iq4gIk3wkv?=
 =?us-ascii?Q?Zy+eCSiSBAsaiZXAH+5K7XR4VPZPQ2UK/NPxGCsxTOaatAuj5Q3/bEqD6aBm?=
 =?us-ascii?Q?376bi0kTaz2geGXx0zhYsLO2lIy+FlB7Uhn1FT9ZiufQGCKkapwEG0HNciJE?=
 =?us-ascii?Q?qAxvkIbIjD/fVaBDxWI35Y5zbMgh6U1/SYDzxKSNJil+SAZpZrr02c8p0mbA?=
 =?us-ascii?Q?v1j+haswJIy6S0DVxuCDGDd/GwLuFqBiGMtEx71Y0pYkAUii40Q5W1iHvL/t?=
 =?us-ascii?Q?xSzhS757nMnU/xUtVjYUHAVSAJ+xvo3ukkT8oM6tcH5k0p9a2ERs822iDI/W?=
 =?us-ascii?Q?xlLBMZ9DV4msPmB1iQVNfjRC0GLhnL8xcW3YL3LHso2poB/Opu2k?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b6c07b5b-d9d9-4b02-592b-08df55a30543
X-MS-Exchange-CrossTenant-AuthSource: OS7P286MB6859.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:17:56.7823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tbVOplpcGt81uH+2d9wmKvWHsBnjZZ46Lhm+5FhrYOX5tdo34RG3dvLaEzNuuJ/Ojz5I0PCf64UlCwEqHf2R0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB5887

On Mon, Dec 07, 2026 at 05:52:34PM -0700, Dave Jiang wrote:
> 
> 
> On 12/7/26 7:25 AM, Koichiro Den wrote:
> > On Sun, Dec 06, 2026 at 10:09:56AM +0300, Oguzhan KAYNAK wrote:
> >> ntb_transport can stay link-down after both sides have loaded it. The
> >> event at probe time sees the link down and queues link_cleanup; the
> >> peer's link-up queues link_work; if the cleanup runs after that, it
> >> either cancels link_work, or tears the new link down, or clears the
> >> scratchpads while the peer writes them. In each case nothing sets the
> >> link up again until the next link event.
> >>
> >> 1/3 orders the two works: link_work does nothing while a link-down's
> >> cleanup is pending, and the cleanup queues link_work when it is done.
> >> 2/3 retries link setup on a zero peer MW size instead of giving up.
> >> 3/3 keeps the scratchpads (except QP_LINKS) in a cleanup before the
> >> first link-up, so it does not clear what the peer is already writing
> >> for this link.
> >>
> >> What this does not cover, and why it is an RFC: after the link has been
> >> up, a cleanup still clears all scratchpads and can do so while the peer
> >> rewrites them on a real bounce. The peer keeps retrying until it reads
> >> ours, so with 1/3 and 2/3 it normally writes them again, but a clear
> >> between its last write and its read would leave us with an incomplete
> >> set; and a clear between the high and low halves of an MW size gives a
> >> wrong non-zero size for windows of 4 GiB or more, which 2/3 does not
> >> catch. I did not see either in testing. Also, 3/3 assumes the
> >> scratchpads hold nothing from an earlier link at probe time, normally
> >> true after our ntb_transport_free() or a device reset but not after a
> >> crash or kexec. A clear at probe while the link is still down would
> >> cover that, unless the peer can write them then. Closing all of this
> >> seems to need a change to the handshake (a generation number, or
> >> clearing on the link-down event itself); I would like to hear which
> >> direction you prefer.
> > 
> > FWIW, ideally I'd go with the generation number approach, but I suspect that
> > would take a fair bit of rework around ntb_transport_link_work(). I wonder
> > how much of v1 would carry over in that case.
> > Anyhow I'd be interested to hear from Jon, Dave or Allen on this too.
> 
> Thanks Oguzhan for digging into this, and for qemu-ntb. It made it
> easy to try a few alternatives.

I've tried qemu-ntb locally after my last reply, too.
It's really nice that we can turn every odd case into regression tests as they
turn up. Thank you, Oguzhan!

> 
> I think the root issue is that link-down and link-up go to two separate
> work items that can run in either order. Rather than ordering them with
> a flag, how about one link work that handles both?

I also wonderred about a single worker but never got as far as a patch.
https://lore.kernel.org/r/i3b4kyeuwyjssav2kne5uhxmltwl2bmug2weyfaujxtrwlkuox@ms6ozb55tmz5/

053af2b3c6a1 looks good at first glance. Thanks for sharing the PoC :)
https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?h=ntb-linkup-poc&id=053af2b3c6a1

> 
> The event callback records a link-down and always queues link_work.
> link_work tears down first if a down was seen, then sets up if the
> hardware link is up. The event path no longer cancels link_work.
> 
> For the scratchpads, maybe clear them in the event callback on the
> link-down itself instead of in the work. That shrinks the window where
> the clear wipes what the peer wrote for the next link-up. The read-back
> check below catches the rest.
> 
> ntb_spad_write() is a plain MMIO or memory store on all the drivers that
> have scratchpads, so it should be ok in that context. I also took your
> v2 idea of clearing them in probe before ntb_set_ctx().
> 
> With that I don't think 2/3 is needed. As sashiko pointed out, it can
> also retry forever once the peer has read our VERSION.
> 
> One thing to watch out for. The old link_work re-ran the whole setup on
> every link-up event. That is what recovered a side that missed a
> link-down the peer saw. The link_is_up check in 1/3 drops that.
> 
> I tried it on qemu-ntb with one end's link-down events dropped. Oguzhan's
> t4-churn test, where both ends load and reload ntb_transport under
> traffic, gets stuck in the first round with that check.
> 
> I kept the recovery by reading back the VERSION we wrote into the peer's
> scratchpad. The peer clears it when its link goes down or it reloads.
> If it's gone, we tear down and set up again.
> 
> On the handshake question, I'd rather not bump NTB_TRANSPORT_VERSION.
> The two ends can run different kernels. The POC does the same VERSION
> read-back once a second while the link is up. That gives us an ack of
> sorts without changing the wire format.
> 
> The periodic check catches a peer that clears its scratchpads after it
> has already read ours. Koichiro, I think that covers most of what the
> generation number was for. Thoughts?

That makes sense.
(What I liked about a generation number was that if the peer could echo it when
it tells us its RX ring is ready. That way we'd know which MW parameters it used
to set up the ring. I thought it would be simple and future-proof, but I don't
know of a real-world case that actually needs the generation number rework,
especially after reading your PoC.)

I also agree that keeping the existing wire format is a big win here. Thanks!

Best regards,
Koichiro Den

> 
> I hacked up some code using LLM to see if it's something we can agree on.
> 
> The POC is on top of Koichiro's v4 series:
> https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/log/?h=ntb-linkup-poc
> The last patch is test only. It adds the same test_cleanup_delay_ms knob
> as the qemu-ntb test diff, so both can run the same link-up race test.
> 
> The tests are the ones in Oguzhan's qemu-ntb doc:
> https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
> 
> In t5-linkup-race, one end loads ntb_transport up to 30ms after the
> other, and the link has to come up within 10s.
> 
> With the 200ms forced delay, v4 alone brought the link up in 39 of 50 rounds. With qntb's 100
> ms link dwell set to 0 it was 29 of 50. Your RFC and the POC came up in
> all 50 both ways.
> 
> With one end's link-down events dropped, t4-churn passed 20/20 with v4
> and the POC. Your RFC got stuck in round 1. The POC also passed stock
> t4-churn 50/50, t3-unbind-under-load 30/30 with and without DMA, and
> t5-linkup-race with four CPU hogs on one end 200/200.
> 
> I also tried a 300ms skew between the two ends' view of the link. Every
> variant fails there eventually, v4 included, mostly at the QP level. I
> wouldn't read much into it since PCIe hardware doesn't behave that way.
> 
> I added a few qntb properties for this (link-dwell-ms, event-lag-ms,
> state-lag-ms, drop-link-down) and per-end device options, in case you
> want them in qemu-ntb:
> https://github.com/davejiang/qemu-ntb/tree/dj-link-timing
> 
> The live check depends on ntb_peer_spad_read() returning the remote's
> value. There's a readback self-check that turns it off if not. Can
> someone please try this on their hardware?
> 
> Feel free to add additional comments Jon.
> 
> DJ
> 
> 
> > 
> > Best regards,
> > Koichiro Den
> > 
> >>
> >> This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
> >> ntb_transport: Miscellaneous fixes" [1], which reworks the same
> >> functions; the race is older than that series. Not for stable as is.
> >>
> >> Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
> >> [2]), not on NTB hardware: guest A loads ntb_transport, guest B 0-30
> >> ms later; the link must come up within 10 s. A test-only change [3]
> >> delays the cleanup work by 200 ms to force the order; kprobe traces
> >> (ktrace=1 in [3]) tell the rounds in which the cleanup ran after the
> >> link-up event on A:
> >>
> >>                      rounds   cleanup after   link came up in
> >>                               link-up         those rounds
> >>   v4 series              30   10              0
> >>   + this series         100   100             100
> >>
> >> With the v4 series the 10 window rounds were the only failures; with
> >> this series all 100 rounds came up. Without the delay, with four
> >> busy-loop processes on A while it loads, the link did not come up in 4
> >> of 560 rounds with the v4 series and in 3 of 115 rounds without it
> >> (short runs: without the v4 series the guests stop at the removal-time
> >> bugs it fixes). With this series 200 such rounds all came up; such runs
> >> hit the window only once or twice in 200 rounds, so the forced runs are
> >> the real test. With this series the unbind-under-load test (use_dma=1)
> >> and the load/unload test (use_dma=1 and 0) in [3] pass, 100 rounds
> >> each.
> >>
> >> AI (Claude) was used to write and run the tests and to write the
> >> reports; I ran the tests and confirmed the results.
> >>
> >> [1] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
> >> [2] https://github.com/oguzhankynk/qemu-ntb
> >> [3] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
> >>
> >> Oguzhan KAYNAK (3):
> >>   NTB: ntb_transport: Run a pending link cleanup before the next link
> >>     setup
> >>   NTB: ntb_transport: Retry link setup on a zero peer MW size
> >>   NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up
> >>
> >>  drivers/ntb/ntb_transport.c | 60 +++++++++++++++++++++++++++++++++----
> >>  1 file changed, 54 insertions(+), 6 deletions(-)
> >>
> >>
> >> base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
> >> prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
> >> prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
> >> prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
> >> prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
> >> prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
> >> prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
> >> prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
> >> prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
> >> prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
> >> prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
> >> prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
> >> prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
> >> prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
> >> prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
> >> prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
> >> -- 
> >> 2.34.1
> >>
> 
> 
