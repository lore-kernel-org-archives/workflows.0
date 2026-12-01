Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149385;
	b=1njVgXcXcPEB8gC85YMbnAleN5N/S+mltUbOvcq/iXce9cea7uqO/sRq0Dw31BhU3sd5
	 G2BAJ26gmBsN2VjzaJAZidxvjVPc0IyUbKQDlJIhbctmeEidC0PlSIrR1QtXmX/v7km+b
	 thbInmAJKcVczIzy1nt5LpC2WRJ+JI7USHueFWO0LA0r+aQ+skeNShiE5fyvsDUEwTMSE
	 eTSt+CFNDyrmwudC+A35VFl2LRfJ/v7+4Oyhpbv9TsJe1RCAdO+6NcEKbsltin0FxOSd5
	 Q1t/xPImfVvM0mHxTybL3MGLZP1RKEA8rpDv1aJj0qSwqQSImAZrdzc3RtXVgmJZUTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149385;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=82jWtMdPeq89hAdP6iXRfkRt4XwmFG9bWbe6tOpz/ik=;
	b=tQPOxKvmsJfP3zojy4UDflqZL9ohkL6tdMzM+K9IPnuBcFyrPAbl0EVKi89ShCnOHAsY
	 TeSvaP5leP+fiUSceTmDHhxvm8Y6kKiIAv+jz0IvE+ucCWgTCq/xvMGBiL6gb0l6rDrJ5
	 DIXAox9V9Uwlt6cIUn8znFDKvCd2u4szhA3cIH0+ktM8iFY+faFqXy2CNBk3Kg3EdWzvt
	 nFYlGmlEeAdfSxO3zvPxif7VNypbyrPu2CSQQvrP5b4ND7B2bGCWAwWl5N0cboCh/69YL
	 ZFggCmZi1lWqouHdYUCcnvu7q/DEysepmsfMn4jyTA6tYOLbNOsThlfpV/qwjfCFQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFJ64qA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56EF606A684;
	Tue,  1 Dec 2026 18:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFJ64qA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680111F00A24;
	Tue,  1 Dec 2026 18:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149384;
	bh=82jWtMdPeq89hAdP6iXRfkRt4XwmFG9bWbe6tOpz/ik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FFJ64qA4sbb9BdPvN0hkC7BlTDor2vxCAVsCTVZAPCDWam3xrkD2nSRP8dm3y/nWr
	 U9IbMOETVbblM9R1G1B+jbv/99GOowWQjrtMYiXsoELeV++O+KWZCEbFwWbvxAQI66
	 v5vAb6NPT53DZpXWniIV12cKBoRuK9SjrZxzuMARMXyr8LtdJnpyy84FzN9JaK5Ij5
	 9yV8onIa9O3FcKWQIIJxF39skgvy9g2VWki1QKsfk9VryQTk+bVQefSCS1HL5d4a53
	 mLwSEQYAzwCIh1TLa6h8Hr0RQB8sh2pds0UjFAWprFoXkjcuM93J54SltnHwFdci9S
	 9fgHnxQJmknmA==
Date: Tue, 1 Dec 2026 13:23:03 -0500
From: Sasha Levin <sashal@kernel.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Leon Romanovsky <leon@kernel.org>, Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw8Qhz-tjPG4sfLJ@laps>
References: <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
 <d26c1cf4-9151-483e-866c-54d4230226eb@kernel.org>
 <f580db73-0b6e-46b7-8e84-720a69093e66@infradead.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <f580db73-0b6e-46b7-8e84-720a69093e66@infradead.org>

On Mon, Nov 30, 2026 at 09:12:21AM -0800, Randy Dunlap wrote:
>
>
>On 11/30/26 9:05 AM, Vlastimil Babka (SUSE) wrote:
>> On 11/30/26 15:38, Sasha Levin wrote:
>>> Cool, if there's a strong objection to the cover letter approach, let's figure
>>> out some other way to make it better.
>>
>> I hereby strongly object to the "single patch has a cover letter" approach.
>
>+1

Sure, let's drop this approach.

-- 
Thanks,
Sasha
